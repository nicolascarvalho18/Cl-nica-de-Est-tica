import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/app_footer.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  String? _selectedTreatment;

  final List<String> _treatments = [
    'Limpeza de Pele',
    'Peeling Facial',
    'Radiofrequência',
    'Drenagem Linfática',
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.terracota,
              onPrimary: AppColors.offWhite,
              onSurface: AppColors.darkBrown,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.darkBrown, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'AGENDAMENTO',
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reserve seu momento',
                      style: AppTextStyles.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Preencha os dados abaixo e entraremos em contato para confirmar seu horário.',
                      style: AppTextStyles.bodyMedium,
                    ),
                    const SizedBox(height: 40),
                    
                    _buildLabel('Nome Completo'),
                    _buildTextField(hint: 'Como podemos te chamar?'),
                    
                    const SizedBox(height: 24),
                    
                    _buildLabel('E-mail'),
                    _buildTextField(hint: 'seu@email.com', keyboardType: TextInputType.emailAddress),
                    
                    const SizedBox(height: 24),
                    
                    _buildLabel('Tratamento'),
                    DropdownButtonFormField<String>(
                      value: _selectedTreatment,
                      decoration: _inputDecoration('Selecione o serviço'),
                      items: _treatments.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: AppTextStyles.bodyMedium),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedTreatment = newValue;
                        });
                      },
                    ),
                    
                    const SizedBox(height: 24),
                    
                    _buildLabel('Data Preferida'),
                    TextFormField(
                      controller: _dateController,
                      readOnly: true,
                      onTap: () => _selectDate(context),
                      decoration: _inputDecoration('Escolha uma data').copyWith(
                        suffixIcon: const Icon(Icons.calendar_today_outlined, size: 20, color: AppColors.terracota),
                      ),
                    ),
                    
                    const SizedBox(height: 48),
                    
                    CustomButton(
                      text: 'Agendar',
                      isFullWidth: true,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Solicitação enviada com sucesso!'),
                              backgroundColor: AppColors.terracota,
                            ),
                          );
                          context.pop();
                        }
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.bodySmall.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, TextInputType? keyboardType}) {
    return TextFormField(
      keyboardType: keyboardType,
      style: AppTextStyles.bodyMedium,
      decoration: _inputDecoration(hint),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey.withOpacity(0.5)),
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.nude),
        borderRadius: BorderRadius.zero,
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.nude),
        borderRadius: BorderRadius.zero,
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.terracota),
        borderRadius: BorderRadius.zero,
      ),
    );
  }
}
