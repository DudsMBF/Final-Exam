Shader "Custom/Hurt"
{
    Properties
    { 
        // Q1: Which two properties can be controlled through the Material
        // Inspector? What type of data does each property represent?
        _BaseColor("Base Color", Color) = (1, 1, 1, 1)
        _BaseMap("Base Map", 2D) = "white"

        _HurtMap("Hurt Map", 2D) = "white"

        [Toggle] _ShowHurt ("Show Hurt?", Float) = 0
    }

    SubShader
    {        
        Tags { "RenderType" = "Opaque" "RenderPipeline" = "UniversalRenderPipeline" }

        Pass
        {            
            HLSLPROGRAM

            // Q2: Which shader stages do the following two directives define?
            // What functions are associated with each stage?

            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"            

            struct Attributes
            {
                // Q3: What information do POSITION and TEXCOORD0 provide
                // to the vertex shader?

                float4 positionOS : POSITION; 
                float2 uv         : TEXCOORD0;
            };

            struct Varyings
            {
                // Q4: Why must positionHCS use SV_POSITION?
                // Why does uv use TEXCOORD0?

                float4 positionHCS : SV_POSITION;
                float2 uv          : TEXCOORD0;
            };

            // Q5: What is the purpose of declaring both a texture
            // and a sampler? What role does each one perform?

            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);
            TEXTURE2D(_HurtMap);
            SAMPLER(sampler_HurtMap);

            float _ShowHurt;

            CBUFFER_START(UnityPerMaterial)

                // Q6: Why are these variables declared inside
                // the UnityPerMaterial constant buffer?
                //
                // What is the purpose of the _ST suffix in _BaseMap_ST?

                half4 _BaseColor;  
                float4 _BaseMap_ST;
                float4 _HurtMap_ST;

            CBUFFER_END

            Varyings vert(Attributes IN)
            {
                Varyings OUT;

                OUT.positionHCS = TransformObjectToHClip(IN.positionOS.xyz);

                
                OUT.uv = TRANSFORM_TEX(IN.uv, _BaseMap);

                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                half4 mainTexColor = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, IN.uv);

                half4 hurtTexColor = SAMPLE_TEXTURE2D(_HurtMap, sampler_HurtMap, IN.uv);
                

                half4 finalColor = (_ShowHurt == 1) ? mainTexColor + hurtTexColor : mainTexColor;

                finalColor *= _BaseColor;

                return finalColor;
            }

            ENDHLSL
        }
    }
}
