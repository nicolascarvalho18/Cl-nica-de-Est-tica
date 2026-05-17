import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/app_footer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String _selectedService = 'Limpeza de Pele';
  final _dateController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Custom Luxury Header
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: AppColors.darkBrown, size: 28),
                      onPressed: () {},
                    ),
                    Text(
                      'LUMIÈRE',
                      style: AppTextStyles.titleMedium.copyWith(
                        letterSpacing: 6,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.normal,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.push('/booking');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkBrown,
                        foregroundColor: AppColors.offWhite,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: Text(
                        'AGENDAR AGORA',
                        style: AppTextStyles.button.copyWith(
                          fontSize: 12,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Hero Section (Elegant Portrait Image + Soft Pink Accent Block)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      // Offset Soft Pink Box behind image
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: Container(
                          width: 120,
                          height: 60,
                          color: AppColors.pinkWarm,
                        ),
                      ),
                      // High-fidelity image from Unsplash representing Luxury Skincare
                      Container(
                        margin: const EdgeInsets.only(bottom: 20, left: 10, right: 10),
                        height: 480,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://images.unsplash.com/photo-1596462502278-27bfdc403348?q=80&w=600&auto=format&fit=crop',
                            ),
                            fit: BoxFit.cover,
                          ),
                          border: Border.all(
                            color: AppColors.pinkWarm,
                            width: 8,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Text Area
                  Text(
                    'SOLUÇÕES EM SKINCARE DE LUXO',
                    style: AppTextStyles.bodySmall.copyWith(
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.terracota,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'LUMIÈRE',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: 48,
                      letterSpacing: 4,
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Definindo elegância através da precisão. Descubra um santuário onde a experiência clínica encontra o rejuvenescimento artístico de alto padrão.',
                    style: AppTextStyles.bodyLarge.copyWith(
                      height: 1.6,
                      color: AppColors.darkBrown.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Outlined luxury button
                  OutlinedButton(
                    onPressed: () => context.push('/booking'),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.darkBrown, width: 1),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Text(
                      'CONSULTE NOSSOS ESPECIALISTAS',
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.darkBrown,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // Services Title ("Our Bespoke Treatments")
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Text(
                    'Nossos Tratamentos\nPersonalizados',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: 34,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: 60,
                    height: 1,
                    color: AppColors.terracota.withOpacity(0.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            // Services List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  _buildServiceCard(
                    icon: Icons.gps_fixed_outlined,
                    title: 'Limpeza de Pele',
                    description: 'Um tratamento de purificação profunda para restaurar o equilíbrio natural e o brilho radiante da sua pele.',
                  ),
                  const SizedBox(height: 24),
                  _buildServiceCard(
                    icon: Icons.spa_outlined,
                    title: 'Peeling',
                    description: 'Terapias esfoliantes avançadas e personalizadas para uma textura refinada e renovação celular.',
                  ),
                  const SizedBox(height: 24),
                  _buildServiceCard(
                    icon: Icons.blur_circular_outlined,
                    title: 'Radiofrequência',
                    description: 'Escultura tecidual não invasiva usando tecnologias avançadas para lifting e firmeza visíveis.',
                  ),
                  const SizedBox(height: 24),
                  _buildServiceCard(
                    icon: Icons.face_retouching_natural_outlined,
                    title: 'Drenagem Linfática',
                    description: 'Uma técnica de massagem delicada e fluida para eliminar toxinas e reduzir o inchaço facial.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 90),

            // Lumière Essentials Section (Cosmetic products collection)
            Container(
              color: AppColors.pinkWarm.withOpacity(0.3),
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'COLEÇÃO DE PRODUTOS',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall.copyWith(
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.terracota,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Lumière Essentials',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: 36,
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Uma coleção de skincare orgânico desenvolvida para resultados profissionais no conforto do seu lar.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.darkBrown.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Product 1
                  _buildProductCard(
                    imageUrl: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?q=80&w=600&auto=format&fit=crop',
                    title: 'Serum Rejuvenescedor',
                    description: 'Uma combinação poderosa de óleos essenciais desenvolvida para hidratar, nutrir e restaurar o brilho natural da pele.',
                  ),

                  const SizedBox(height: 48),

                  // Product 2
                  _buildProductCard(
                    imageUrl: 'https://images.unsplash.com/photo-1608248597481-496100c80836?q=80&w=600&auto=format&fit=crop',
                    title: 'Creme Essencial',
                    description: 'Um creme celular ativo que atua durante a noite para restaurar a firmeza, densidade e luminosidade da pele.',
                  ),
                ],
              ),
            ),

            // Testimonials (Dark Rich Aesthetics)
            Container(
              color: AppColors.darkBrown,
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
              child: Column(
                children: [
                  const Text(
                    '”',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 100,
                      color: AppColors.terracota,
                      height: 0.6,
                    ),
                  ),
                  Text(
                    'Experiências Lumière',
                    style: AppTextStyles.titleLarge.copyWith(
                      color: AppColors.offWhite,
                      fontSize: 32,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 48),

                  _buildTestimonialCard(
                    testimonial: 'O atendimento aqui é absolutamente de primeira classe. Os profissionais são extremamente qualificados e o ambiente parece um verdadeiro santuário.',
                    author: 'CLARA MORAES',
                  ),
                  const SizedBox(height: 24),
                  _buildTestimonialCard(
                    testimonial: 'Recomendo fortemente os tratamentos faciais. Minha pele nunca esteve tão saudável e radiante desde que comecei meu programa mensal de skincare.',
                    author: 'HELENA CAVALCANTI',
                  ),
                  const SizedBox(height: 24),
                  _buildTestimonialCard(
                    testimonial: 'Uma experiência inigualável de cuidado e precisão estética. Verdadeiramente o ápice do skincare de luxo.',
                    author: 'MARIANA MENDONÇA',
                  ),
                ],
              ),
            ),

            // Form Section ("Begin Your Journey")
            Container(
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
              color: AppColors.offWhite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Comece sua Jornada',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: 36,
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Agende sua consulta pessoal. Diga-nos seus objetivos e nosso especialista entrará em contato com um plano de tratamento personalizado.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      height: 1.6,
                      color: AppColors.darkBrown.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 36),

                  // Contact Details
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: AppColors.terracota, size: 24),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Av. das Nações Unidas, 123 - São Paulo, SP',
                          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, color: AppColors.terracota, size: 24),
                      const SizedBox(width: 16),
                      Text(
                        '+55 11 99999-9999',
                        style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),

                  // Interactive Text Fields
                  _buildLabel('NOME COMPLETO'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _nameController,
                    hintText: 'Digite seu nome completo',
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('ENDEREÇO DE E-MAIL'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _emailController,
                    hintText: 'Digite seu endereço de e-mail',
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('SELECIONE O SERVIÇO'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.darkBrown.withOpacity(0.15)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedService,
                        isExpanded: true,
                        dropdownColor: Colors.white,
                        icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.darkBrown),
                        items: <String>[
                          'Limpeza de Pele',
                          'Peeling',
                          'Radiofrequência',
                          'Drenagem Linfática'
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: AppTextStyles.bodyMedium),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          setState(() {
                            _selectedService = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('DATA PREFERENCIAL'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    controller: _dateController,
                    hintText: 'AAAA-MM-DD',
                    suffixIcon: const Icon(Icons.calendar_today_outlined, size: 20, color: AppColors.terracota),
                  ),
                  const SizedBox(height: 40),

                  // Submit Button
                  CustomButton(
                    text: 'ENVIAR',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Consulta solicitada com sucesso! Contataremos você em breve.'),
                          backgroundColor: AppColors.terracota,
                        ),
                      );
                    },
                    isFullWidth: true,
                  ),
                ],
              ),
            ),

            // Footer
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.pinkWarm.withOpacity(0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkBrown.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.pinkWarm.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.terracota, size: 32),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.titleSmall.copyWith(
              fontSize: 22,
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              height: 1.6,
              color: AppColors.darkBrown.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard({
    required String imageUrl,
    required String title,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 300,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
            border: Border.all(
              color: AppColors.pinkWarm,
              width: 6,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: AppTextStyles.titleSmall.copyWith(
            fontSize: 22,
            fontStyle: FontStyle.normal,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: AppTextStyles.bodyMedium.copyWith(
            height: 1.5,
            color: AppColors.darkBrown.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () {},
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'DESCUBRA MAIS',
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTestimonialCard({
    required String testimonial,
    required String author,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.darkBrown.withOpacity(0.4),
        border: Border.all(
          color: AppColors.terracota.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            '" $testimonial "',
            textAlign: TextAlign.center,
            style: AppTextStyles.testimonial.copyWith(
              fontSize: 18,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 1,
            width: 30,
            color: AppColors.terracota.withOpacity(0.6),
          ),
          const SizedBox(height: 12),
          Text(
            author,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.nude,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.bodySmall.copyWith(
        letterSpacing: 1.5,
        fontWeight: FontWeight.w600,
        color: AppColors.darkBrown.withOpacity(0.7),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.darkBrown.withOpacity(0.15)),
      ),
      child: TextField(
        controller: controller,
        style: AppTextStyles.bodyMedium,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: InputBorder.none,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
