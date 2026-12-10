Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908923;
	b=C64BmS7DMSMXccOTq9VeBIig3ztTTdTNObj+K+qG/GivuBZ3/v6IYC5JHHFCisWIl3tG
	 rz00DckI1ABBJik0nthF1vOjH9WaiVidEYuhMZZpkrMuVuJBXKRwo/UsSnVrZecTMvdvf
	 WnKlkYYGPogKMTQ5lgzE4EkBmrxU9v3JV0nJPNu4fs5pVMiyZ6VUQMvTzJEpgKDpSBnDD
	 bFl5jAcO8k7BFdIa4qBUjx+Ie1/LHwakNPlgPAfUF6T6mHyLcsd7I2I01jrbGyJRZHsVP
	 jR7buoQ4+wubi3bGmhioKt/DNLP7mADo4B2iOcKuch0Zo9yYPLehekYwA4qTCSxmg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=;
	b=3yR4iIYAhAKsWOBtbW19/3sCumwkMXC4+LJKZ1Nvd7tMxySLOWxutOFhVaV/AcGXa0UD
	 ceGffpRXoaMgKqPefJvtGp1KpOKjhOwPM1SrLzsd42CJi2I2jstIZchS8j2jDzROjvzXl
	 qggx6mkFpR9msHvabTh1oumg/YPtKg3u8kJXCPttj9Fhk8IgbUpb0I9WWCX7J1V/YjSMI
	 hyfXRHF6v1CZHxD6IO6WUxAVjK2Awnu9zMTqTs3JG4AYmE0SI4fXqUnlwoiEQZi1wlGG4
	 tNV9hCNC7luGWotwl53qeFmEdF7bWXbv9uEkwYNYam04bb0zTZG8AjcE8o8TpeH+ocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioHxqXHH;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD47606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioHxqXHH
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5739295e9.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908921; x=1797513721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=;
        b=ioHxqXHHyriVergXcEG69vckDKZp0DrpzZeN71fYma1SJTgpdKe+1zoGmJV0Q7Ay3I
         9TSAvCC7BVgkS84MzBlmtP+fxiaCyZUYQChwumVTwFkzHEtLb1oP0LUpT2Tfe4VDEh0l
         oY/RYsI/VcuYB9szNfionIA6RS5JXUT069cYaJ492OqSqEUHL8rRwZ6NBtjS5yXxYhp2
         WqJSE9PvDwifnO9++arkGKC4xjSmwdQm29EYCFvJDYhreM9tCsLGZo9GvAeOSGPKYQz7
         g1bxp5rUDdvjY+WvLE3n5nGvpBUGaZyGpwilUAZEzLZ9FormhsLLyhV/JGLrc3hIfJVK
         iaVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908921; x=1797513721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=;
        b=1oHtSLl9KoCgpixwuunemp6xbpXBhqTvzxzE0WyQuCumPQtVJkkaNxOlA1OWnQeaFb
         bKP7BLy5SomuTt6m3rcA87B13bGyIv+vSL4HqrG4dIHxFZ27dxWJ/DH4AOasMyxBTx/+
         iDR6j2RcwT+E0aHcdta7q2iZ+nMYwFd9K73qwN76u5NOf3S7YOXeEk9YmKobq4vu1ITK
         Xv0T5xTUl88iHLCkhtY0u5DFGPUrTC5cxEikN32Eq9/s+/VRwPLhHAwDBUePzJaS9YjE
         68HTl/UkPi9A96JSHS8BFdfZzLpLlAJ2QR+LAY1ohnUDElO5N1hM27YaEeFoxT1LQ5lH
         T5Fg==
X-Forwarded-Encrypted: i=1; AL+hErGEk9PdU/SQbbYJ5lBX0F3AndYRu3k3HYl8K3DHJVagVTGCCid9kBeWfLbOHab6Ev6+I7nftv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i0CJmWsi1tePRjY+GKn+bdUj68l2ePwkqA3qVfYPeSLMUKWP7
	n62UBOIbGVuaf3O/2oPC4MdI7U5q4watOS4V4RkDDTGQyJuKnqAuQGlv
X-Gm-Gg: AZFdTZc415SKKuB0KKOd7NkwnO/P5CG6wVQPiJDGyTYYEeOgma/9hJM+2d9TQMdIulP
	Oh4U6OUNfg3Ta6V8QlW5HpoflrWbe0KU9/6wa0cuPDIrtHGOnHpnv2GLaVBCc7m4kAB2H2dxUtC
	dIkXOnxVVqARv0DY2QWu4xLnHo3mlhlIbMFxaWiUsSeZIPCW5XvmwvZnRfWn081tq9UPztJDk2+
	y4+BuQSs5ly5+iGA3W+O8eoKsriY+dUzIA4gEcWTcabEc5fvDwzPhH36GCRUzo8sqzgd6+Wk17S
	/pg5OtpGhkMKPoUTc9TxXQQRn0x7rJVcJNC1zI2NrYt2D2Up9nbLCbS7ty30yrSVpQCYWDbND2j
	LTOlUJYPdRpYGWuyNbtmODcFUU5wvuITH7zHM9MV/GYGxn8Wq35IF8Yxa753VM4Dl4Wlsnp4gDp
	PWC+R9t/g8+priDt+gRRKJrKBnrdKnFMH0b175Q6fjXBvpZue5J4gbL3iACy2Dj4OjCf0Mn79Rp
	iUXXrP4m+5fHJX0CTuZJludxQwegMjDiRflMucwcIrpTCFIlPaQDD9kW9sBS3yYGbsfmnC+jNbv
	zNkOAa9FlpeWU+tthHHLUlF8zLhU2hW4BiNAF8W5LnaJn8d5xmHIgcK2suRruhCMrg==
X-Received: by 2002:a05:600c:4e8d:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc1bc8d618mr9236775e9.29.1796908921338;
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm51693325e9.3.2026.12.10.05.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
Date: Thu, 10 Dec 2026 13:21:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Arun Iyengar
 <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
Message-ID: <20261210132159.54702494@pumpkin>
In-Reply-To: <20261208145335.2357050-2-wens@kernel.org>
References: <20261208145335.2357050-1-wens@kernel.org>
	<20261208145335.2357050-2-wens@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 22:53:33 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> 
...
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 17cc0dc7e79d..947eac0170aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -535,7 +535,7 @@ struct dma_features {
>  #define BUF_SIZE_16KiB 16368
>  #define BUF_SIZE_8KiB 8188
>  #define BUF_SIZE_4KiB 4096
> -#define BUF_SIZE_2KiB 2048
> +#define BUF_SIZE_2KiB 2032

Is BUF_SIZE_8KiB valid ?
Should BUF_SIZE_4KiB be changed as well?
Maybe define as (16384 - 16) (etc).
I expect most people who will even vaguely understand to code
know the small powers of 2 off by heart - so no point obfuscating them.

I'm also not sure the iB suffix makes sense either.
The buffers aren't that precise size.

David
