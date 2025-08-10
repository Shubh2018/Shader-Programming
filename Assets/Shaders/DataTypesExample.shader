Shader "Unlit/DataTypesExample"
{
	Properties
	{
		//Integer
		_IntegerPropery("IntegerProperty", Integer) = 0
		//float
		_FloatProperty("FloatProperty", Float) = 0
		//Tex2D
		_Tex2D("2D Texture", 2D) = "" {}
		//Tex2DArray
		_Tex2DArray("2D Array Texture", 2DArray) = "" {}
		//Tex3D
		_Tex3D("3D Texture", 3D) = "" {}
		//Cubemap
		_CubeMap("CubeMap", Cube) = "" {}
		//CubemapArray
		_CubeMapArray("CubeMapArray", CubeArray) = "" {}
		//Color
		_Color("Color", Color) = (1,1,1,1)
		//Vector
		_Position("Position", Vector) = (0,0,0,0)
	}

	SubShader
	{
		Pass
		{
			HLSLPROGRAM

			#pragma vertex vert
			#pragma fragment frag

			#include "UnityCG.cginc"

			struct v2f
			{
				float4 pos: SV_POSITION;
			};

			v2f vert(appdata_base i)
			{
				v2f o;
				o.pos = UnityObjectToClipPos(i.vertex);
				return o;
			}

			fixed4 frag(v2f i): SV_TARGET
			{
				fixed4 color = fixed4(1,1,1,1);
				return color;
			}

			ENDHLSL
		}
	}
}
