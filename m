Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452507;
	b=25yaWvN1TpjjRMuowYmIumgC1vlZozaH1LrfgcmnqJgiV33NfUCphexu2JcyKVX4YDxU
	 P8RG+ptqhZO9jBZFn1jwM85b1CMJi5laxO+YAPVQzeKo2DyVQYF7GeYehVFO7jhLnOvOO
	 04whDBfkUchIcbDV1/Nd5qtIc2y+9mcigtft8jaRKPT9uccfPgOQulLjCBXRw+pyqvcyV
	 C3OvzjC69C0DJgglbUj7OboItYhMsBjuN8AZ7SaR5qgU4KzcSLpHaBAUFBBA8zVaZi4bE
	 VQ+Ua1qaxO7zkP74KFKBJrVOEsLxADW5qH2NLsHiWx051FSR8ufcjIxPC0ezMs//2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
	b=dAJqyNXJyXxT4s25Is95p5MF0EGsHWNB9opDlmrf7ZaA0Pu1owCigw1zAvODLZ4/zQWO
	 EmpP0P3G2ouDptxkO9VN8njZhFKTrF28NqCsPpgOH2Sxusxp7tmXF4yiY0bbb4Vspq9Je
	 +V+TnkLU+fgN0ObH5H21WsioNO7+SU7rk7DbgMy5L6nk1EGo5RXiY2BObORIe9ajO0reE
	 uxWJ+vjixZzTIauppgNMai/NAfehi5dl6HKhjQPTbe8pvbnFkiSRYnq7zEX5u5hlK8nIi
	 xwesC3K2Z+BSV4p7GLPpK2RuHOwbwG3gzjQ08pKCt/BlFjLmXYc1GtH3r/SjKOoAicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="itF/scJ1";
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A806F606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A806F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itF/scJ1
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso1263112e87.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 22:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452505; x=1797057305; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=itF/scJ1Wwwq//uWd/Y7jqj0OBIUNLGWACbcSuy3gNdPxBY2+e2n8PvjWdXP5nWQ/L
         YSuohNTtSANpUT5htIbWZSS6vTFrojIWEV+V6Sg4dvWa3jwwN2jc8yDU0amYYdqWR4bY
         JjFmiuWlsYLS4A0XNip4axxv3uiNx4HbGygtmlNWEgDA6RfItyWx5tla3FWVq9W/MSaB
         PrELF7vzZ8IGB4sK9hhqQQWYRKuuG0CdTuDpbk3flidTaWtIvA2+ljcZnEza+VnHVc5l
         l1FM6AGDpeguBm47M6nLxYePPDGCHATLoasqahcvJA+Lwws2m2/Cq+RQvv4ZHGrNpQ7K
         LaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452505; x=1797057305;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=Dyr5UVKgdwPrUg18EvF2lqoxCiPgwpZYpTy22f/z6Vh0zfLalJW/zzwcguQrhfx11A
         wSLvFjX2UQdkdKYc6QTaRlnDeA8YvSpJpGF4aKUs2jLa4dy4qhcN4R5KjS4YdYhVKU42
         a0HtdUzrWvT7e26uut2MoRTCsPhs8fNqB9JUR8IZMCL0AzXTWR2yrO0YBWDtxNp1wJGT
         GT9bhC34Lt6de+PBWTmddLl3xpLmQ2xj183LmZWeX3CO+BbBMS8BDeKI3GeLFKoU0Zqm
         rbm9oiECoYsZNaoXGB4NSkJ6oUQu5k6wGDguDumOe3Nr36EjjHSwqWT+lp+WPf5rXcz/
         Y8Sw==
X-Forwarded-Encrypted: i=1; AL+hErGYYyxIO1F5i5s88GxcXNSjSPOCapkFbyy8aoo1foV0R2kI9PsrZZdPAwOJj6pgEqhLihSXWWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbIZ296ux49c6z8vCpOr6n67mG+Q7LsxuafrjOVOBmsWEeWVT0
	F/1uPC/6zosdUsOjKjCjrj9Dao9vvvEdQZ2bZgPkZr8pA4cl91Yg5IEr
X-Gm-Gg: AZFdTZeOBXs6I3HyKlZAtddMPCS+P8n+LfudMqycHBXHUITbbKP97DBjPK6V/z6H1mm
	xkoUxGFgg/nElTbPgcFdC7Y/45BztuRjbA4nUDX5Np7D+oVrT9j0pDv2CwfhpX0ZTWzIC6/i8KF
	IDmYOwSaqXmg3rvGpweKV7xPFLVz5aXMk+S/VisE47LU7zd0EVVbvF2keqWJzWg1fSbNS0SrqTK
	UPpt+6igO7ye6msIFEeqApyDvHusTfhN5TWYfaj4dpoo0Y0aP/+SP4PS2ZLCE8MAJtlD9CdKWtz
	G4xmNZxZ+7yle6BWbCTdErHBJREa+PSej7EqkdQpN5FFG2goDviaXMinaNtPcYc9l4o+1EO6F87
	vYllQVyMcrJe18USxSb4bQasR3b8gvb2OQMjQndsX6fP9mHStuknIW3Yn9qzjEvontkEp/MGbyj
	gX8v2al1vBOihtM/M8gTK6hJ+kwROpGSpBmz5XFTwmJGJU5GftuXEDt8bgU0UN0fBFORrEJ/0VA
	7ZGRRguXKT8yo3uwNL2/kIyL2fvwZR0dnHtwrNVIdTN2hJSnP5U58V56neFcoU4TgXc5/u+zx4t
	hdJUxe7ACg5gSDZ8AJ3X1cPLAyIUIYMo7nYInmv9oqb95MvHfbyZDaM=
X-Received: by 2002:a05:6512:2381:b0:5bf:d000:bca3 with SMTP id 2adb3069b0e04-5c3861b0035mr978865e87.49.1796452504703;
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a691esm1245338e87.2.2026.12.04.22.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v5 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <179644615714.3146.7992850630581806957@kernel.org>
References: <20261204-b4-cs7542-mdio-v5-2-c9b9b51bf58d@gmail.com>
 <179644615714.3146.7992850630581806957@kernel.org>
Date: Sat, 05 Dec 2026 09:34:53 +0300
Message-ID: <179645249338.5.18151925024678829415@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. The v6 draft uses a 6–20 us timer window for
the polls. The immediate first read and the 10 ms timeout remain in
place. The polling tests and ARM built-in and module builds passed.

The binding now rejects clock-frequency. The new schema validates the
Almond+ DTB and rejects it with clock-frequency added. The driver still
uses the firmware's prescaler and enables the APB input. The APB clock
source is measured, but the divisor encoding is still unknown, so a
rate check based on a guessed formula would be misleading.

The SDK's control register describes START and DONE. I found no
documented idle status or abort command, and have no hardware evidence
for a late completion being attributed to a subsequent transaction.
The draft continues to report a timeout directly, as discussed in the
earlier review.

pw-bot: cr

