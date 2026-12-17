Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551013;
	b=bRrl81smNdmlahhlLgIPOSk1EStPe8AxjoTzJKbzbWWXHnGU/I2oCp4r4JqOUlXu/WKU
	 /1f3ZLMxgH8rGXKXS1HZyS9q6KT/0cnC5kNVYMKPx+F4P+ql7VBRDuOSGf7diEGJbKCjD
	 YtXEyZt3ousmHFYA1BzHgVV93HVCE8txj0cOYMvh3HY7eUeWYjY82S6OwKY+WTHMFo7Ht
	 Fth4Q5fa1tpqbbY+ErRfWh5dj64nxDZY48Rq1hjn2FXJeC8/wijUE3WAOI3WLdPdgFBrM
	 8SjRhcDbL1UBFVHqZAxQTy2eB//CUoxcntwX6hK92XT1+3PRxUvrvJTR0duI6qRYxCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
	b=HCBua2TJZPsw3TXro+4KvIzEDHFvdKizpboVHftrsK0aAGLWDNCQybAUSDEXLxCZ8jks
	 17BabbV1FJZpOM3J46HXLg5KJr8ZHWzwpsFra1WMut+SKvqMlKVHL5eKV4TTqXzSKkQZp
	 jg9RhTdNSmP0xytxo7yRz7EEj0Fq1zk+zhxbbpJf/4UhVJPDI+YrYEVsZJBF5iqrEEDdT
	 18BTXY2PZLg8TPK8XwP8quFFAt/+H0lYL7Ak/sh/cyJQG2stsYwfLg4NA8nZx3bTYIKEt
	 WYUgDiKzuHKp+ag/gA7kLlBlUztYfSgCxhM+CzEBEdFSy65hw5ce6UmhODq1ve3DhlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37C0606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh9OWMaC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so7819375ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551012; cv=none;
        d=google.com; s=arc-20260327;
        b=kqmaOxazMvzSTRsxGBENIqVP9uVUez1pOWJ9tzXJS/PYnD3VPMKgeAWKb3FslPzhQu
         xrQDm7S558vTqzEI2xJdxsdVmSINJBj3ATk4DSNJiHnDd5s4tZaOOJzP3b6lgPTvQa3d
         9FMXtb3lhcr6RyeCuuDQHkuXHNyaKHfwHJgN0IFh23PQm/GTcGzWewd6/zH49AJ1PDzd
         3Ro5tbOi6GdMLJKwfBL9ftcHjPSl9gkQXOG3zDz8Q/4i8Pyjnj5CnGbNvDsujvgJ5lZK
         dXu9vJM9QJ5EwsrHCSrEdTQzp8GARTdvO1TskX5YVuw/WtUFSUKg6hEYOKVCWMosAUks
         o7zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        fh=ToZq5vI5EWaCVN1UHCQ1/sxIOv3/tFU2Z/zvAjMMqHw=;
        b=rvzEMJbDnwcApuvkTkp3/UT9IfuOGRaXrkZoZh68T+WncP+On3eL5V85vW+pRgXJAr
         pOIHGdHiOwL3mqVvaFv8Riarir66AIQqZfyP2XxOFSa24kZD6m8jjKUveY170K1E/fqN
         37BbxgekfQthR6q9KyZZbX2plevHJo3nQ3ocDbjyox3TGbQgVKSfV4rKUo/IwT+5pFUt
         iSNyYbKrG1Y/iiJMzZLNkF+BKGRpIXs5Xw78+MNw28YjmabYeFJGMlV5lX7oNXFxKbvQ
         5uzFrplUfkjb0tJ/c6Xrq0GKlsIsuyWz0AGbStpShF6HwlUDvwD6lLeWObR1+iSOY2zu
         2IJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551012; x=1798155812; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=hh9OWMaCTiQgsOc6r35UWypGM64Tyyo+p5tOi2MStVGCC9bulBebuS6u1vBjQ3rfRx
         R4CQIUU9ZSo0OpUaL3JgwkZEDjhZ0dYThhlQh30uppADObim/6h9cRDqvHZXmFLV45ka
         Lw0UQRMZS+SzKux1Gg7ukAEP6G5c/zlcgEfJPevRH7hLRpeojW5jBmB8shkF3quHwnCR
         +Obdo0ux9NZ2GLQs7X1nfhm4OjATKcv6+pXWjmxju1ac99KcNI3V9gOjtmyWXpwKr41W
         HBGYCuZf2eGR1rtd3OS8bSUbUnM3Pec+Qu2gjG/GnwCBjJnToHqQ0pbRK14EgErMa7Xk
         iJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551012; x=1798155812;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=dtFRavbvVuBm7GATIAaJvTrV2HxBewo1d2F8jNs428IWwo7S/2cvx3q/hz0kDsKzbT
         bdCsFLSazNNpPCrX+yjmVS21qqXBEpw05P1n6gi+H2IrASZlSD6gPVPXEiHtjoEQDhaE
         hj4nhx6qD3j2q4y9CH4pnUiPreydst6zo3ueReKfjvJ4RWWG8sZIojDivQ9FhqTS/vlq
         TTlp+ahhONUnW5crprUy1SGeMPkFRsK+jfEbdEB9YawQoVGcSwfFo4qXqRuuFM+ljwLA
         d/EPtZVl164eKr9Pgp6muPbaVxG2ouI+kJy4LpCWc2c/zBQmHA9CRBKx88Ew+CeNQh0y
         GfDA==
X-Forwarded-Encrypted: i=1; AL+hErHLxN+RakikcVwUwzzfWIPNbgWVA/j6t1rotBVMFyUI1YQpxytCPNYb2xc3H1WS0ZSU94CVa/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIhNnwKn9dYoCuQpZPF6jIZwJg++fBpn96x/A26zxs4H9pM8xg
	10HoANvJzwKxd0GN2Jb1LxAWUCLmxE7UxBfXWfhd8tJYEJ3RYU+oy0Ezw3nLwS/fPhbjIMc9RIa
	QDZVrBeTQdDSBqq4+EBCyZRg9xzM5Wg==
X-Gm-Gg: AZFdTZcuwjU3+Mw0ved7+4gQg8zvv30LPv7Vfc4CrKt6CVpHE30lLnH/7zXMOzB8BMW
	vDAUy2kcFSmIrVgfk/YxfF6snVaNvsnyFuWEQAvSMCh33iEX+mkQ6JCkem5VoYVA0cCLLkT4I4a
	KUkD4Uh0zo0E8K87qfQ30GZEwEdidtkojTkT6YtFAqte4qN5TvXo+pVynZDu/Esg35vYN49bjME
	ZfEnkZYE0ZP6Stx14QRGHfhDl/eD6ZoGeICNZrtOCHxxDvuTjsQZ5vD9owzHwAnN3u3matqHuht
	PmZ8+scB+3FcILoPsAknJfkgoPUk6nYZGusuaCeUPQWGOsyzvce8DR7fe2/PEg8rR7HJFHiLTAr
	ulrQhgC68nXMOvC9HiFVMefe3Vfl5qzHF+CMss6IZkPjPKtfPuGDVuEH1TA==
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f5488823c7mr29679385ad.5.1797551012043; Thu, 17 Dec 2026
 15:43:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com> <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
In-Reply-To: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 18 Dec 2026 01:43:20 +0200
X-Gm-Features: Aa3M54r2aWStGQl4lR3P8pDr07onG-Igy8eNMn3TrKGzNESc8FarOJYHdC6mRBQ
Message-ID: <CAARotkdAyAJVz8MCi7MvGm6Y01Fgew3E8MTqGBHAr3ppVehNRA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
	Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 15/12/2026 10:39, Konrad Dybcio wrote:
> On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
>> From: Asdlerto Korry <korryasdlerto@gmail.com>
>>
>> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
>> smartphone, which is based on the SM7325 SoC.
>
> [...]
>
>> + /* NFC chip power, switched by TLMM 42 */
>
> Some of these comments are too verbose, e.g. this one we can clearly
> deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
> other part of it

Will drop it in v3, together with the other comments that only
restate the properties.

> [...]
>
>> + /*
>> + * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
>> + * have no headroom left and the touchscreen loses touches.
>> + */
>
> I'm not sure I can parse this

Sorry, badly worded. S1b, S7b and S8b supply several LDOs. If these
SMPS run below the stock voltages, the LDOs they supply have no
dropout headroom and the touchscreen stops reporting touches. That
is why the minimum is set to the stock voltage. v3 will say:

/*
* Keep S1b, S7b and S8b at the stock voltages: below them the
* LDOs they supply lose their dropout headroom and the
* touchscreen stops reporting touches.
*/

> [...]
>
>> +&ipa {
>> + /* the IPA firmware goes to the Samsung IPA GSI PIL region */
>> + memory-region = <&ipa_gsi_mem>;
>
> Please rename the label to ipa_fw_mem and drop this override

Will do: /delete-node/ &ipa_fw_mem and define ipa_fw_mem at
0x8b710000 (0xa000) in the board dts. On this phone the stock
firmware loads the IPA image there, not at 0x8b700000.

> [...]
>
>> +&usb_1 {
>> + dr_mode = "peripheral";
>> + maximum-speed = "high-speed";
>
> Is that a hw limitation? (i.e. no ss/dp altmode even in
> flash mode?)

Yes, it is a hardware limitation: the M52 port is USB 2.0 only,
with no SuperSpeed and no DP alt mode. Samsung's stock DT also sets
maximum-speed = "high-speed" on dwc3, and the stock kernel has no
DisplayPort (CONFIG_SEC_DISPLAYPORT is not set, FSA4480 disabled).
I also tested it: with the QMP combo PHY enabled and the controller
at super-speed, a USB 3.0 stick over OTG still enumerated at
480 Mbps.

Thanks for the review!

Korry
