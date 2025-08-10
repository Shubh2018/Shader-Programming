Shader "ShaderProgramming/VertexManipulation"
{
	Properties
	{
		_MainTex("Main Texture", 2D) = "white" {}
		_Color("Color", Color) = (1, 1, 1, 1)
		_AnimationSpeed("AnimationSpeed", Range(0, 3)) = 0
		_OffsetSize("Offset Size", Range(0, 10)) = 0
	}

	SubShader
	{
		Pass
		{
			HLSLPROGRAM

			#pragma vertex vert
			#pragma fragment frag

			#include "UnityCG.cginc"

			struct appdata {
				float4 vertex : POSITION;
				float2 uv : TEXCOORD0;
			};

			struct v2f
			{
				float4 position : SV_POSITION;
				float2 uv : TEXCOORD0;
			};

			fixed4 _Color;
			sampler2D _MainTex;

			float _AnimationSpeed;
			float _OffsetSize;

			v2f vert(appdata IN)
			{
				v2f OUT;

				IN.vertex.x += sin(_Time.y * _AnimationSpeed + IN.vertex.y * _OffsetSize);
				OUT.position = UnityObjectToClipPos(IN.vertex);
				OUT.uv = IN.uv;

				return OUT;
			}

			fixed4 frag(v2f IN) : SV_TARGET
			{
				fixed4 pixelColor = tex2D(_MainTex, IN.uv) * _Color;

				return pixelColor;
			}

			ENDHLSL
		}
	}
}