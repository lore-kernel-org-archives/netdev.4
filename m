Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594709;
	b=EOBXe8fT3zFrGfU0MOTJOMle5BZ1zKo5mY4olIaCPmXCJ2k6wG2CwhevFdGHZ3U3T+jD
	 Ait862Z80lFBZrdR436Vr1pcZPx2fYyR7FOoUgLpK0OGDZBFHfuVruKSQnCW+HLvxjrLA
	 w5Ekn9vdu+App9BG2pyDpSSVgMFNqxYv9m6siWB03SM1ymAH9ikxAwWF+8gEwYU+IN8cx
	 9KXEu1YPsbi6xcESjxPJ9ZR8KwtkcWjHd2vkVVqVMjklH2iJ20jaheaWqjSUpggrutGrn
	 DCaaBiHPxJKq0tDyxTv0A2PEc02QMCy60vC2HI2639OE0ZpA3Iay8shytS52DGm4W7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XjsTyuo3VNXuP6RffRnDy4Lr/F92up48RgjWSoQaHBE=;
	b=XwApxT9WmdEx6q+LaJTHsENTkcpqRfTA9LyP/Ns6hTahNIopb4jlbV586hbA6hO9VRmK
	 6QVX87Ldl5trZqcTHkbepIzAavAFXCZ9O6CCm3ZNaQyyOB2L69v0D2Ou39NCzYdUblbpr
	 q3g8TbvTNHxg8SpSw4oqs+trwaywoiLjcPsjRfB9PsDDjOuvvFAkCAKAdPKjH1v8zVa9i
	 2ExfnJ2zk1htx34hs/BEof/PEpGMdFbpLlXD2isinlAEie8qHkejEEW/TabN5iLgMwbyA
	 RJ8g0yb5cUDu9hHlmp544TR27lqqWuNV3uXYIhjilbIiczbjosbgjdKUxpVFc1lA0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOZTaskR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6D2606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOZTaskR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso3366362eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594708; x=1797199508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjsTyuo3VNXuP6RffRnDy4Lr/F92up48RgjWSoQaHBE=;
        b=mOZTaskR6lsAWSusZFk5lhoJUWJxASLgo+8lCVNlNuzLyy/LwIq34COySRk7Umpmtb
         6bICdlqlOa8HFMnaIimlkUpxJwjpg/IMKwpXgMfLr+aKTScmC1/pgvBHqV4wbuUdk4VP
         XjXMvcvhcVLzf1VtMGmFDydBnoIvg/mM2iUiaLu0+b0ZRVF2TBfH8hnwEuR7TocgVXo0
         WRfN6M05/QOwl22k6UxcmQMB0xWneEJChjoJSKcnK559ns97DoutlNKBGYCxkpa7J/3B
         Aa34a5wZci8M0RyXo64Wg/F50qKEffkyFHeE+/XVr1KdlH0KkQhqOla+EOUVAXzTd8bi
         nsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594708; x=1797199508;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjsTyuo3VNXuP6RffRnDy4Lr/F92up48RgjWSoQaHBE=;
        b=VRIxcBqvRYuft2sneVC2KwB11H4TDuwB97tNUamkuqAgEfRFluGWFc698r1mcN2eDn
         QRLPU15J/hEjKk3nQA0qhKZc/CvwjN37tz9ic+92kIWEwGpwi0vTqU3L9ZYrAwXiLeJU
         30RDG19Lo6zYaK2/ai6MlOQqJi6F82f0ILXF4srFEp+bekYmLT07EUyKImEOn6LZswzs
         J7gk3ytVTpPCu/RMV0QaKtA9K3nshwK6A+G7TY07XldG8RA6MxaOB0aTWElwYL2kBzwS
         iVoeS7hidUgyFNur/F0MsAHZwoikHiXZJLSDcXC/9SIkapcjkir6DemerUarfd/oJ/ou
         Lmaw==
X-Forwarded-Encrypted: i=1; AL+hErHzd8nYcU/2zEAIkHovxT1iAmUhroJTuZZa13Sz4TMvNF9ySd0RucaUExs9Y2BZQUp4z5kbuCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuIHphFMPZG20mePy5JSqshbdt8Q4CmUfcknFYf6IR6s1Qdg+t
	ECgrRIyoEzH7KoSuK9atPIVFJJe3iXeaedaNSRLp/nfz//PCWOHktTsoblXqxVHakiE=
X-Gm-Gg: AZFdTZdVg1/Gft4EyUITMlEqXzD0pLyPdncgjNM0N2AP51ucM15Rgo4xqtg+oWtYNPc
	WDP0JYTzg5++OqE02yoMROGj2YvW2zdMflLCdZZhusNmUJFLJAJuhxKBDa+PrVWSQPmEd7xOUi1
	VFEByYukNOns9Y/qZZxLZoeGYJZWiFTQD/+3uSOB8ZCtug15Wk1rz8/Sc4dVlq04jM5/Hlxqkvm
	vac8t8nBB6MTmL6Uoq0k56/DXT/itTIDrkYYKSC3KGqWHCFtLQmfTU8VvXOvKiYRhwUCGbU8Zxk
	q8CbEOHKjq5H78zhaBmSlvgypHkOU+Ps3ouf5cj2e4KCfTLwaVeSPLG1m6TZO9Cp+KLNuLIkqYH
	dDNA/lR8dyDfafosWIDEJfgM46KtAmhaHZNyOffUFCIdxPr+6Y70POvlnZUuqjw9ljEoIgCEfok
	Bj9eFkbddgkvq/IFzIeCQwRa2L5e3I8IVN22vFmfyP/4BWeKMKh2Cjts6F90go2fFLKPBS5imkp
	kTVuoVsofdmj3PFf/VKWN6gsChILGi5sJCH9MhGDePis3f4eRnCyv9GGAwLIr5EGui1vJV3Tbx2
	II4AW20y64NEs4QDBhL2za3RCpMG1feBVHZJtgnfEhHTuBdvIg5ERZHghfU6GicJiKYPy8vD5Oq
	OvISAi5Ct41Iojc3bXUpXwac=
X-Received: by 2002:a05:7300:ce11:b0:386:a3fe:44de with SMTP id 5a478bee46e88-3875219f969mr8258597eec.28.1796594708279;
        Sun, 06 Dec 2026 14:05:08 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm37996144eec.25.2026.12.06.14.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:05:07 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: service DMA channel status from the MAC IRQ in multi-MSI mode
Date: Sun,  6 Dec 2026 19:05:04 -0300
Message-ID: <20261206220504.26029-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <1eecfe24-5778-408d-b8c6-54d5e53e3a4f@bootlin.com>
References: <20261206201447.29596-1-paulojjj@gmail.com> <1eecfe24-5778-408d-b8c6-54d5e53e3a4f@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Maxime,

On 12/6/26 22:33, Maxime Chevallier wrote:
> I'm not sure what kernel you're basing this on, but this should already be
> fixed on the net tree :
>
> https://lore.kernel.org/netdev/20261113103236.2184751-1-maxime.chevallier@bootlin.com/
>
> Can you give this a try, see if it solves your problem ?

Thanks, and sorry for the noise. You are right: my tree is sunxi/for-next
on top of v7.4-rc1, which does not have 686b5f47f8cc yet, and I did not
check net before sending. I should have searched for the Fixes: commit.

I applied your patch instead of mine on the same tree (Allwinner A733,
dwmac-sun55i GMAC210, Radxa Cubie A7A, multi-MSI). The bidirectional
iperf3 test that used to hang the board within about a minute now runs
for 600 s: 906 Mbit/s TX / 504 Mbit/s RX, eth0:mac fired 395 times,
equal to rx_buf_unav_irq (395), rx_process_stopped_irq and
fatal_bus_error_irq stay at 0, and the board stays responsive.

So please drop my patch.

Thanks,
Paulo
