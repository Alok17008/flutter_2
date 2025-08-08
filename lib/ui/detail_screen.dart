import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/detail_bloc.dart';
import '../data/detail_model.dart';
import '../di/injectable.dart';

class DetailScreen extends StatelessWidget {
  final String isin;
  const DetailScreen({super.key, required this.isin});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DetailBloc>()..add(DetailEvent.loadBondDetail(isin)),
      child: Scaffold(
        backgroundColor: Color(0xFFF9FAFB),
        body: SafeArea(
          child: BlocBuilder<DetailBloc, DetailState>(
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: CircularProgressIndicator()),
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (detail, tab) => SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back Arrow
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 20,
                          top: 8,
                          right: 8,
                          bottom: 20,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: SizedBox(
                            height: 36,
                            width: 36,
                            child: Material(
                              color: Colors.white,
                              shape: const CircleBorder(),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () => Navigator.of(context).pop(),
                                child: Center(
                                  child: Image.asset(
                                    'assets/back_arrow.png',
                                    width: 18,
                                    height: 18,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Left-aligned Logo, Name, Description, Badges
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 20,
                          right: 16,
                          top: 0,
                          bottom: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 4),
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Padding(
                                  padding: EdgeInsets.all(4),
                                  child:
                                      detail.logo != null &&
                                          detail.logo!.isNotEmpty
                                      ? Image.network(
                                          detail.logo!,
                                          fit: BoxFit.cover,

                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Icon(
                                                    Icons.image,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                        )
                                      : Icon(
                                          Icons.image,
                                          color: Colors.grey,
                                          size: 32,
                                        ),
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              detail.companyName ?? '',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF111827),
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.only(right: 24),
                              child: Text(
                                detail.description ?? '',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6A7282),
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SizedBox(height: 12),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE7F0FF),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'ISIN: ${detail.isin ?? ''}',
                                    style: TextStyle(
                                      color: Color(0xFF377DFF),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFDFF6E6),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    detail.status ?? 'ACTIVE',
                                    style: TextStyle(
                                      color: Color(0xFF059669),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12),
                      // Tab Bar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Container(
                          color: Color(0xFFF9FAFB),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _DetailTabButton(
                                label: 'ISIN Analysis',
                                selected: tab == 0,
                                onTap: () => context.read<DetailBloc>().add(
                                  DetailEvent.changeTab(0),
                                ),
                              ),
                              SizedBox(width: 24),
                              _DetailTabButton(
                                label: 'Pros & Cons',
                                selected: tab == 1,
                                onTap: () => context.read<DetailBloc>().add(
                                  DetailEvent.changeTab(1),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Divider(height: 1, color: Color(0xFFE5E7EB)),
                      ),
                      SizedBox(height: 12),
                      // Tab Content
                      if (tab == 0) ...[
                        _FinancialsCard(detail: detail),
                        _IssuerDetailsCard(detail: detail),
                      ],
                      if (tab == 1) ...[_ProsConsCard(detail: detail)],
                    ],
                  ),
                ),
                error: (msg) => Center(child: Text(msg)),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DetailTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _DetailTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected ? Color(0xFF377DFF) : Color(0xFF6B7280),
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 6),
          selected
              ? Container(
                  height: 3,
                  width: 90,
                  margin: EdgeInsets.only(left: 0),
                  decoration: BoxDecoration(
                    color: Color(0xFF377DFF),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )
              : Container(
                  height: 3,
                  width: 90,
                  margin: EdgeInsets.only(left: 0),
                  color: Colors.transparent,
                ),
        ],
      ),
    );
  }
}

class _FinancialsCard extends StatefulWidget {
  final BondDetail detail;
  const _FinancialsCard({required this.detail});

  @override
  State<_FinancialsCard> createState() => _FinancialsCardState();
}

class _FinancialsCardState extends State<_FinancialsCard> {
  bool showEbitda = true;

  @override
  Widget build(BuildContext context) {
    final financials = widget.detail.financials;
    final data = showEbitda
        ? financials?.ebitda ?? []
        : financials?.revenue ?? [];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'COMPANY FINANCIALS',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: Color(0xFFA3A3A3),
                      letterSpacing: 0.5,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 25,
                    padding: EdgeInsets.all(2),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() => showEbitda = true);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 120),
                            padding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: showEbitda
                                  ? Colors.white
                                  : Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                                topRight: Radius.circular(0),
                                bottomRight: Radius.circular(0),
                              ),
                              border: showEbitda
                                  ? Border.all(
                                      color: Color(0xFFD1D5DB),
                                      width: 1.5,
                                    )
                                  : null,
                              boxShadow: showEbitda
                                  ? [
                                      BoxShadow(
                                        color: Color(0x11000000),
                                        blurRadius: 2,
                                        offset: Offset(0, 1),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Text(
                              'EBITDA',
                              style: TextStyle(
                                color: showEbitda
                                    ? Color(0xFF111827)
                                    : Color(0xFF6B7280),
                                fontWeight: showEbitda
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 2),
                        GestureDetector(
                          onTap: () {
                            setState(() => showEbitda = false);
                          },
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 120),
                            padding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: !showEbitda
                                  ? Colors.white
                                  : Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(0),
                                bottomLeft: Radius.circular(0),
                                topRight: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                              border: !showEbitda
                                  ? Border.all(
                                      color: Color(0xFFD1D5DB),
                                      width: 1.5,
                                    )
                                  : null,
                              boxShadow: !showEbitda
                                  ? [
                                      BoxShadow(
                                        color: Color(0x11000000),
                                        blurRadius: 2,
                                        offset: Offset(0, 1),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Text(
                              'Revenue',
                              style: TextStyle(
                                color: !showEbitda
                                    ? Color(0xFF111827)
                                    : Color(0xFF6B7280),
                                fontWeight: !showEbitda
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 180,
                child: _ApiBarChart(data: data, isEbitda: showEbitda),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ApiBarChart extends StatelessWidget {
  final List<dynamic> data;
  final bool isEbitda;
  const _ApiBarChart({required this.data, required this.isEbitda});

  @override
  Widget build(BuildContext context) {
    final months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
    final years = ['2024', '2025'];
    final yLabels = ['₹3L', '₹2L', '₹1L'];
    final barCount = 12;
    // Find max value for scaling
    final maxValue = data.isNotEmpty
        ? data
              .map((e) => (e as MonthValue).value ?? 0)
              .reduce((a, b) => a > b ? a : b)
        : 1;
    return Stack(
      children: [
        // Grid lines and axis labels
        Positioned.fill(child: CustomPaint(painter: _ChartGridPainter())),
        // Bars
        Padding(
          padding: const EdgeInsets.only(
            left: 48,
            right: 16,
            top: 32,
            bottom: 32,
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(barCount, (i) {
                  final value = i < data.length
                      ? (data[i] as MonthValue).value ?? 0
                      : 0;
                  final barHeight =
                      (value / maxValue) * 68 + 1; // 68 is total bar height
                  if (isEbitda) {
                    final topHeight = barHeight * 0.55;
                    final bottomHeight = barHeight * 0.45;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 14,
                            height: topHeight,
                            decoration: BoxDecoration(
                              color: Color(0xFFB6D2FF),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                          Container(
                            width: 14,
                            height: bottomHeight,
                            decoration: BoxDecoration(
                              color: Color(0xFF111827),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(6),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    // Revenue chart: solid blue bar
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: 14,
                          height: barHeight,
                          decoration: BoxDecoration(
                            color: Color(0xFF377DFF),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    );
                  }
                }),
              ),
            ),
          ),
        ),
        // Month labels
        Positioned(
          left: 48,
          right: 16,
          bottom: 8,
          child: Row(
            children: List.generate(barCount, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: SizedBox(
                  width: 14,
                  child: Center(
                    child: Text(
                      months[i],
                      style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        // Year labels
        Positioned(
          left: 90,
          top: 12,
          child: Text(
            years[0],
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ),
        Positioned(
          left: 180,
          top: 12,
          child: Text(
            years[1],
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ),
        // Y-axis labels
        Positioned(
          left: 0,
          top: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(yLabels.length, (i) {
              return Padding(
                padding: EdgeInsets.only(bottom: 34),
                child: Text(
                  yLabels[i],
                  style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _ChartGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFE5E7EB)
      ..strokeWidth = 1;
    // Draw horizontal grid lines
    for (int i = 0; i < 3; i++) {
      final y = 32.0 + i * 34.0;
      canvas.drawLine(Offset(48, y), Offset(size.width - 16, y), paint);
    }
    // Draw vertical dashed line for year split
    final dashPaint = Paint()
      ..color = Color(0xFFD1D5DB)
      ..strokeWidth = 1;
    double x = 144;
    for (double y = 32; y < size.height - 32; y += 6) {
      canvas.drawLine(Offset(x, y), Offset(x, y + 3), dashPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProsConsCard extends StatelessWidget {
  final BondDetail detail;
  const _ProsConsCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    final pros = detail.prosAndCons?.pros ?? [];
    final cons = detail.prosAndCons?.cons ?? [];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pros and Cons',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            SizedBox(height: 16),
            Text(
              'Pros',
              style: TextStyle(
                color: Color(0xFF15803D),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            ...pros.map(
              (p) => Padding(
                padding: const EdgeInsets.only(top: 12.0, bottom: 0.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                      ),
                      child: Image.asset(
                        'assets/pros_icon.png',
                        width: 18,
                        height: 18,
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        p,
                        style: TextStyle(
                          color: Color(0xFF364153),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (pros.isNotEmpty) SizedBox(height: 18),
            Text(
              'Cons',
              style: TextStyle(
                color: Color(0xFFB45309),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            ...cons.map(
              (c) => Padding(
                padding: const EdgeInsets.only(top: 12.0, bottom: 0.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/cons_icon.png',
                          width: 18,
                          height: 18,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        c,
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IssuerDetailsCard extends StatelessWidget {
  final BondDetail detail;
  const _IssuerDetailsCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    final issuer = detail.issuerDetails;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/issuer_icon.png',
                  width: 18,
                  height: 18,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 8),
                Text(
                  'Issuer Details',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
            SizedBox(height: 16),
            if (issuer != null) ...[
              _IssuerDetailRow('Issuer Name', issuer.issuerName),
              _IssuerDetailRow('Type of Issuer', issuer.typeOfIssuer),
              _IssuerDetailRow('Sector', issuer.sector),
              _IssuerDetailRow('Industry', issuer.industry),
              _IssuerDetailRow('Issuer nature', issuer.issuerNature),
              _IssuerDetailRow('Corporate Identity Number (CIN)', issuer.cin),
              _IssuerDetailRow('Name of the Lead Manager', issuer.leadManager),
              _IssuerDetailRow('Registrar', issuer.registrar),
              _IssuerDetailRow(
                'Name of Debenture Trustee',
                issuer.debentureTrustee,
              ),
            ] else ...[
              Text('No issuer details available'),
            ],
          ],
        ),
      ),
    );
  }
}

class _IssuerDetailRow extends StatelessWidget {
  final String label;
  final String? value;
  const _IssuerDetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Color(0xFF1D4ED8),
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
          SizedBox(height: 6),
          Text(
            (value == null || value!.trim().isEmpty) ? '-' : value!,
            style: TextStyle(
              color: Color(0xFF111827),
              fontWeight: FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleButton extends StatelessWidget {
  final String label;
  final bool selected;
  const _ToggleButton({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
      decoration: BoxDecoration(
        color: selected ? Colors.white : Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
        border: selected
            ? Border.all(color: Color(0xFFD1D5DB), width: 2)
            : null,
        boxShadow: selected
            ? [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ]
            : [],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Color(0xFF111827) : Color(0xFF6B7280),
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          fontSize: 15,
        ),
      ),
    );
  }
}
