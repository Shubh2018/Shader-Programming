Shader "ShaderProgramming/OutlineShader"
{
	Properties
	{
		_MainTex("Main Texture", 2D) = "white" {}
		_Color("Color", Color) = (1,1,1,1)
	}

	SubShader
	{
		Cull Off
		Blend One OneMinusSrcAlpha

		Tags { "Queue" = "Transparent" }

		Pass
		{
			HLSLPROGRAM

			#pragma vertex vert
			#pragma fragment frag

			#include "UnityCG.cginc"

			sampler2D _MainTex;

			struct v2f{
				float4 pos: SV_POSITION;
				half2 uv: TEXCOORD0;
			};

			v2f vert(appdata_base v)
			{
				v2f OUT;
				OUT.pos = UnityObjectToClipPos(v.vertex);
				OUT.uv = v.texcoord;

				return OUT;
			}

			fixed4 _Color;
			float4 _MainTex_TexelSize;

			fixed4 frag(v2f i): COLOR
			{
				half4 c = tex2D(_MainTex, i.uv);
				c.rgb *= c.a;
				half4 outlineColor = _Color;
				outlineColor.a *= ceil(c.a);
				outlineColor.rgb *= c.a;

				fixed4 alpha;
				alpha.r = tex2D(_MainTex, i.uv + fixed2(0, _MainTex_TexelSize.y)).a;
				alpha.g = tex2D(_MainTex, i.uv - fixed2(0, _MainTex_TexelSize.y)).a;
				alpha.b = tex2D(_MainTex, i.uv + fixed2(_MainTex_TexelSize.x, 0)).a;
				alpha.a = tex2D(_MainTex, i.uv - fixed2(_MainTex_TexelSize.x, 0)).a;

				return lerp(outlineColor, c, ceil(alpha.r * alpha.g * alpha.b * alpha.w));
			}

			
			ENDHLSL
		}
	}
}