import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, this.onBackToLab});
  final void Function()? onBackToLab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(title: 'Algorithm details', onBack: onBackToLab,),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'FIELD GUIDE / AES'), SizedBox(height: 14),
                    CipherHeadline(title: 'Inside the\nblack box', subtitle: 'Advanced Encryption Standard',),
                    SizedBox(height: 18),
                    Container(
                      width: double.infinity, padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.primaryClr, borderRadius: BorderRadius.circular(17),),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('128', style: AppStyles.style24Bold.copyWith(color: AppColors.onPrimaryClr,),),
                                SizedBox(height: 4),
                                Text('bit block', style: AppStyles.style10Regular.copyWith(color: AppColors.onPrimaryClr,),),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('10–14', style: AppStyles.style24Bold.copyWith(color: AppColors.onPrimaryClr,),),
                                SizedBox(height: 4),
                                Text('rounds', style: AppStyles.style10Regular.copyWith(color: AppColors.onPrimaryClr,),),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('2001', style: AppStyles.style24Bold.copyWith(color: AppColors.onPrimaryClr,),),
                                SizedBox(height: 4),
                                Text('standardized', style: AppStyles.style10Regular.copyWith(color: AppColors.onPrimaryClr,),),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('What is AES?', style: AppStyles.style20ExtraBold.copyWith(color: AppColors.whiteClr,),),
                    SizedBox(height: 16),
                    Text(
                      'AES is a symmetric block cipher. The same secret key encrypts and decrypts data in 128-bit blocks, using a sequence of reversible transformations.',
                      style: AppStyles.style14Regular.copyWith(color: AppColors.textSecondaryClr, height: 1.4,),
                    ),
                    SizedBox(height: 16),
                    Text('Follow one round', style: AppStyles.style20ExtraBold.copyWith(color: AppColors.whiteClr,),),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity, padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text('01', style: AppStyles.style16SemiBold.copyWith(color: AppColors.primaryClr, fontFamily: 'monospace',),),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('SubBytes', style: AppStyles.style14SemiBold.copyWith(color: AppColors.textPrimaryClr,),),
                                    SizedBox(height: 4),
                                    Text('Replace bytes using the S-box.', style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text('02', style: AppStyles.style16SemiBold.copyWith(color: AppColors.primaryClr, fontFamily: 'monospace',),),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('ShiftRows', style: AppStyles.style14SemiBold.copyWith(color: AppColors.textPrimaryClr,),),
                                    SizedBox(height: 4),
                                    Text('Shift the rows of the state.', style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text('03', style: AppStyles.style16SemiBold.copyWith(color: AppColors.primaryClr, fontFamily: 'monospace',),),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('MixColumns', style: AppStyles.style14SemiBold.copyWith(color: AppColors.textPrimaryClr,),),
                                    SizedBox(height: 4),
                                    Text('Mix bytes within each column.', style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text('04', style: AppStyles.style16SemiBold.copyWith(color: AppColors.primaryClr, fontFamily: 'monospace',),),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('AddRoundKey', style: AppStyles.style14SemiBold.copyWith(color: AppColors.textPrimaryClr,),),
                                    SizedBox(height: 4),
                                    Text(
                                      'XOR the state with the round key.',
                                      style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Initial key addition comes first.\nThe final round skips MixColumns.',
                      style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity, padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Color(0xFF2A2819), borderRadius: BorderRadius.circular(16),),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('SECURITY NOTES', style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),),
                          Text(
                            'Use AES-GCM for authenticated encryption. Never reuse a nonce with the same key. Keep keys out of source code.',
                            style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr,),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    CipherPrimaryButton(label: 'Try the AES lab', onTap: null,),
                    SizedBox(height: 55),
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