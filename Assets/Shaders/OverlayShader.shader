Shader "ShaderProgramming/OverlayTexture"
{
	Properties
	{
		_MainTex("MainTexture", 2D) = "white" {}
		_OverlayTex("OverlayTexture", 2D) = "black" {}
		_Direction("Direction", Vector) = (0, 1, 0)
		_Intentsity("Intensity", Range(0, 1)) = 1
	}

	SubShader
	{
		Pass
		{
			HLSLPROGRAM

			#pragma vertex vert
			#pragma fragment frag

			#include "UnityCG.cginc"

			struct v2f {
				float4 pos : SV_POSITION;
				float3 normal : NORMAL;
				float2 uv_MainTex: TEXCOORD0;
				float2 uv_OverlayTex: TEXCOORD1;
			};

			sampler2D _MainTex;
			float4 _MainTex_ST;

			sampler2D _OverlayTex;
			float4 _OverlayTex_ST;

			v2f vert(appdata_full v)
			{
				v2f OUT;

				OUT.pos = UnityObjectToClipPos(v.vertex);
				OUT.uv_MainTex = TRANSFORM_TEX(v.texcoord, _MainTex);
				OUT.uv_OverlayTex = TRANSFORM_TEX(v.texcoord, _OverlayTex);
				OUT.normal = mul(unity_ObjectToWorld, v.normal);
				
				return OUT;
			}

			float3 _Direction;
			fixed _Intensity;

			fixed4 frag(v2f i) : COLOR
			{
				fixed dir = dot(normalize(i.normal), _Direction);

				if (dir < 1 - _Intensity)
				{
					dir = 0;
				}

				fixed4 tex1 = tex2D(_MainTex, i.uv_MainTex);
				fixed4 tex2 = tex2D(_OverlayTex, i.uv_OverlayTex);

				return lerp(tex1, tex2, dir);
			}

			ENDHLSL
		}
	}
}