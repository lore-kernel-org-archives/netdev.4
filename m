Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497110;
	b=oxpVdT0hQr2M1PMv2Tz2stjPYSGY33fTT709+F2cUFZoJpkMILvoEwXfkSQf/cgpVQ7P
	 Rt3ySLAI6jOIrSIEX2BbRLIdUr2iuGXZFWZKDhrNdDW9mRHkuTxfY54GuAgFMaSTfrGN7
	 YqkbOvJUAKAqVc/3TpHMaiQXZdA/cTZfZm1zaLqyIz42TeNJW+Igj4sxRnnEFsFk3PMFn
	 dJDS18lA0j7Xq3mtFnFFDfmQvtFyfBOPuys+6jOCuUulkjV7+2rb+8V8G3+YJyspyl4I4
	 LEM4PGxzJUodvIM2NWjQkXIG4b5qPpgZ65e/VcTGq10I0CcB3wbUjwRFhqC/RnDCVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
	b=plveWwL5Bm4Dop21c7Bfer+QBJgHpPoIiFtYJjKLG5NPs+3w+Q0yC+NmsRFd7x/l9gmF
	 xCt0WFOaI3NoOte7bRXJEX+wvSxgfXRFhr1JTS7CHArclKgK8l5ONgbB3tF0jQfwHr6kb
	 PECF6r93zQ35gqriXBJnyCm+8vlfdHNbdos2Ajj7xp28TLLUsMJpEG/Oiftw2s7Ir/lWv
	 9qOIIj0MuAb3e4slmtFM+/ZYi+SDZjwz+JtU0h4zAqPbrx+KZEL2oNK7BecciBAKnvN6J
	 U8/m0JPpc0o74MSv8qBw8TYiIx5kNU+L2AqDyl2yGmQNAWgoV5+Ytxg0fkESBpHxumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YlCx9aKs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C84F606A68B
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C84F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YlCx9aKs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so2999665e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497106; x=1798101906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=YlCx9aKsLJBnugg0ntSg9o0ZjZNtMqghnBH+39toNoILGD2GAM6OdjIGu3vBWP/mrX
         f4oc0Mm017EyfcVyWI4nEmHCL5XzcaffdStT/+d+h09e9ayBgLtCVfKlbhqdKM/JhxSv
         +dYQFLfnVXsn9VRJQWW3mYk69pargmBihhj4xH/6keu0E093KYulWnnH700Ln3tXeo7u
         SJzsD6puuZTP6iX0pgOkL+6L5iG8ZSodllQ9U78+TJi5im/PmZZn0Fk1t6vjem1GfqNY
         xDO1tQrdfhRs6NpLuoWJ4HblaPfTcrFfTmQjx1XwmTi26TQLkKBQntFQf82j0i/dyCIw
         Q6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497106; x=1798101906;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=b0EsvznSN3XiHMp54QWWDkKD1d8jZ8+ZwYiFSLRTGXF3gYfZ9/p0PElXbGt6qWl2d+
         GhkdR8NI7RceEQmOc9KSsu3HIbd2tgJ/QWyz8fUAIIbZv/h6prtDwfrnT1VPyBp3dJOy
         vRizo0qicgKXixcEoF370WT5l+frl9ZgDgEOwsDMxmc3hTKmTa7imiT33dtySp4x/qww
         V1dFJxrmvQM4k3g6+nmUbapD2rtKZ8t+kd4ZqGwv2SXQYnPJxa9qkhdh48f+0WnMBG61
         e3p+jvPEbGDHztRi4OYCsP5rn23Ci+yyX/csu+JdzTZRDNFqVEEsIQVPebWbsUvnKp2C
         coag==
X-Forwarded-Encrypted: i=1; AL+hErGm/c7SoSc+TfathGKxJXgVWxyChfoDI/i4kweho9aRcK24hcC2upjJfBP1frSRrnlzaj3E0Gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhjztKHf+5CHa6vtTsvjrw2P8kiy7I2W33P5au7MIhSAkMDCF4
	jN0sQkodANavOZNiobquMDnrdyhBLM3vn3oYW7Qgii0ot+RfBGqifhzW7XIG9elfKsk=
X-Gm-Gg: AZFdTZdEXV5/pM2Jjt7/TltqzNfLPNHVICtWvgkpjxAMClIJc+tNg8DxSQWjh37FF1L
	lF2ViA+FtFsuzLhrpKv59vswTpdI0F7Qgp4U7WdVDt9kXZgZMA7bP3Cp+ygoflp2QOf41AvWWhi
	tkw5WG9U7b0+FfxTsmg5zIYn2CnkI2Y47fAgjuc6ZPaIicKF9wsmFkLCTTXPdI9/SUwLFg7aBBu
	WVezzd0r8xG5EtXWEoVFWY0fzWyWMNhJsuBiSM8OBalRNwsnhGcy69R9tnOVn4TUCeS+/TnfTHO
	HtxCS2Q9ReWvnuJPcuzZXzrLoZ677P4LSoCFzJ8IuQXzowpBPoy3oOn/Qk0tZ3SCuztVL8Ge7Vb
	0q/lp+6L0uzg0FMkHpbOfNVyuQrBu5AXffJvIILGn2jWqjUkl2b98ZN2Ou/SPBm0m70LFIo9eq9
	DvaD7wExTrMZ0XoVF4H1W7kamZvBCaW6J2ZeCwLGTgrDOHkYL6ezAbf2T3jtrHEpDw5wSQ2wAq8
	kd8VBNyfqt+bWjopmaS7hSjXLLPZF+cKk+sQx/uoV3wXROjNrmtESSa45OIMBHrfJl9gvTDBJfG
	jDVCN5w3ofsHmr+m+bsyi2msY6AvtsnHYGXLMnGFGcSfL/iVdojz3+G8zjHx5/GAVHyWkSOhjWJ
	h1eyFeIkMiQsnnxUnbKH7juhgd3+u4w==
X-Received: by 2002:a05:600c:3492:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bd9e0bbaeemr16111525e9.9.1797497105580;
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm36624995e9.1.2026.12.17.00.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <a9132908-7f14-4263-bcbb-34e56acf7e45@linaro.org>
Date: Thu, 17 Dec 2026 09:45:04 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v9 4/4] arm64: dts: amlogic: t7: khadas-vim4: enable the
 ethernet port
To: Lucas Tanure <tanure@linux.com>, xianwei.zhao@amlogic.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Igor Velkov <iav@iav.lv>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261128071610.27855-1-tanure@linux.com>
 <20261128071610.27855-5-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261128071610.27855-5-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 08:16, Lucas Tanure wrote:
> The board carries a Realtek RTL8211F gigabit PHY on the external
> management bus, connected to the MAC over RGMII. Its address pins
> strap it to 1; it also answers on 0, the RTL8211F broadcast address,
> so the vendor tree lists 0.
> 
> Enable the controller and the management bus multiplexer, hand the
> controller the ethernet pins and point it at the PHY. RGMII needs a
> delay on each of its two clocks. The board traces add none, so the PHY
> adds both, which is what rgmii-id asks of it.
> 
> The PHY interrupt is on GPIOH_6, so link changes are reported, not
> polled. The reset is an RC network on the board, not a SoC pin: no
> reset line.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 23 +++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 0fa83362b417..7b86ab2579aa 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -14,6 +14,7 @@
>   	compatible = "khadas,vim4", "amlogic,a311d2", "amlogic,t7";
>   
>   	aliases {
> +		ethernet0 = &ethmac;
>   		serial0 = &uart_a;
>   		mmc0 = &sd_emmc_c;
>   		mmc1 = &sd_emmc_b;
> @@ -256,6 +257,28 @@
>   	};
>   };
>   
> +&ethmac {
> +	status = "okay";
> +	pinctrl-0 = <&eth_pins>, <&eth_rgmii_pins>;
> +	pinctrl-names = "default";
> +	phy-mode = "rgmii-id";
> +	phy-handle = <&external_phy>;
> +};
> +
> +&eth_phy {
> +	status = "okay";
> +};
> +
> +&ext_mdio {
> +	external_phy: ethernet-phy@1 {
> +		/* Realtek RTL8211FD-CG */
> +		reg = <1>;
> +
> +		interrupt-parent = <&gpio_intc>;
> +		interrupts = <GPIOH_6 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
>   &i2c_m_ao_a {
>   	status = "okay";
>   	pinctrl-0 = <&i2c0_ao_d_pins>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
