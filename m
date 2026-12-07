Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651892;
	b=4OkyeBWCv5olwsvm7JPYoWgmTzP+/erI/N85YfFC53jn/TpENoaUYrlOUwN8yOCyJ6tw
	 nJlyG1Ma2eEa3M2wn7tWxLXLYGYg3R4GDT0MZQ3lFOPlGiSN0TXQCfxK0677nZtGNy5JB
	 9/ZluXvbtILG1VqlLM/vCX7OlvZof/WoJUd5pl0X0N9xjKIDOf/Q+bTxw+cgHT3GPmaGE
	 cBwARXIdXK2I4GztXvFp6XXvX5n+oszNgrmPGG1q0AhWK2gwHLcfDtTE/9w1f2YajnPQL
	 sRuvJIZVsiNFm02NIXHJwPBzLRi6SH78HwJxLSTXn0X0EOsXldiyrea3U1+IFLxYYzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
	b=voVG2QnPee6z8XV2iCDdRAPLKoG38Kesz2xgD1eEyR3hyWsuJDS6aJ7GA2Ei+hiSZ9es
	 cTbu90VkjAnIUTPpX+wwD7Ycoh8QjaDZuFbpCEOugVr8YrZRXPP2tcrb/tLhflYYTN/m9
	 JExbTxQl2XMQNnRwviSUBouOFe8X0jqlTTbeb7uTIxNIzLGR5DJBZ73saPrWf4a79JIAg
	 82yHqpct8V3a12/yXFgE0lCkhM1vaDV/DemmsaihDrpUcEgKlamMDTvYpdgXjmsb6zh3X
	 q22CpioGkLxA9LuWsgCfX3krxlatBNbFJ5tQu4yXsHF+XwHeJ0rDNpRx8aEFSX4L/SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C84606A336
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C84606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ti8pIgzq
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3972654a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:58:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651890; cv=none;
        d=google.com; s=arc-20260327;
        b=OedjaS+kg+R8YpbP5CkC3s6rGv8drBlr7g+wNjwJy8lAcjFzOSylcpdCPDfbVkrlzj
         t4bxsNjyrcshljgCmAQZrGFP+6D/tDz4QYWwzVIbWUbL4kkTQy3LPa0Izi0OTJ8V0dam
         GGU/dV8tFVlvmn2+nF9vAtWSnpRbcCVZzJe4Gh27Fbm8YHgYBc+5Ui1TOpXPqwlDgWtb
         jKBGwFSmWUyYU14202lZLOfDwHDf+sbf6mxrkQ7F56Og8LLDjgZ8Kh9KvvCzyLMLbSZW
         WxUKYh2rI4FIXbwN3jW2DWHRkVteah9KCh9a1dNrwvyuAwBhGStR5Y1Rk40nfSXDFIMX
         hdKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        fh=q/QLiV6+CujXWnJGdXL2FggN21zuQ9lzv49cjLposYE=;
        b=pbByTLzOEfQuIsGVf3IQcq+iAGWYXTqC7riN3rGHrfgt437VJZNa1+s7QbH+538lXW
         IN2RvR64wCPaqfbbc8UgOIg3u5S0FYBQLVnr7C28wE9M3DMIHOHLVtJGEdZFtDzb8uIa
         h7UJvaFBUVG2tyFmZohCEOGWYjkRcaWyNkk2UPdplUKC3s4U6YOBV73qkHzwMfS5APns
         4f9qcTx9KXBbqWQL4y69a1XD60+lw4uzi+DwmOuxpPKAYqKrglPBwj/9alRyk2aUiUg0
         hebjRVCZh3atGtJij0IeY2515nK2VwAM/VT5kXIV0ThO8XVVEXFIkwcBJxc1sgy0VAfb
         aeTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651890; x=1797256690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=Ti8pIgzq2nrhngCf7sqfhSt1lmkimOHn8SOoaI78phkMZIJhTDLKR67v1Cnhaw6l/B
         HYqRuTEp6aMGejvcrG9NhVKhLVvrhjt+JE1q1fe2up46i1Q3z6zmrCycqd0Z8Qp7vGS4
         VaiGnuL22ZvlweGWXus0fKocIYyhbdUfbyplnGwoL6y00PcWZIzerm76RF3u6jhTXWC1
         OZRyO7dpn+e+h6oYQB4B0B81uv676m4iZ7T36wMi2BIXG6ZkE/SnVQnwq57UYFHSVCKL
         uAqTdDKSaMxhuzJECBEKl2uBDEv4f//OSXjLrX/U7UOjZN9P9IGSkoICX08WxpPjmwiq
         Pptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651890; x=1797256690;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TiXGxAJ7TbOgwH8zsZ6AuY3INNzF2dO30/smq4mY4rE=;
        b=feVWok3o/pqMrUTz7EyzZ8Lv1riDAa4NovnPprH2gvraNZ9Fhndwvs1EGTLDMWJ9Sv
         AsypVcBVP4fTDBMMot6J92M7Zp4HHle3nJwPhBKTZvuJ9ZpLjmNMZj0O4JCrbyVhtWuM
         MsIm2uDwGdejcjz+XANrXNKWErOjWngiXxnPIwOsfb/+RR8v7c7vtym0GLZR07YuS91C
         KReIxRQAiD6/64zQGKd7Gob7p5CTm26Klvmni42gfaUwwiGDYmTw8UHvDzTTTTlF6Yxm
         uu3NNCWIs0ErtW3iC72kqWatP1mz3zFhm1XBfzAbfJE8mQColfrq35yKMPcaoK/glRxH
         ygNA==
X-Forwarded-Encrypted: i=1; AL+hErH8fHjmEThwHU05woPtQmw34LRNXFN+7fCneN8g+yJuEuvS3TcjvRRz0Ap/WB7A3qdzEufRF5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYKu+fdaotwXj3hOXO4pPV+AILHs+bQaC944+FCcc8lTESBKZh
	gwiTLd3EwEPcCMH+jjMXXPsLB7wi1bItvDheRrenrusI6W3wrfWaPJisfl5WbluySil1g2dhLm3
	mS7UEe8a7CmbSHNyUItp3vlMjLUZ+aws=
X-Gm-Gg: AZFdTZdQ2VTHqjVQmAJQqdkMA0fHhyanLWFbkYuGF7BagogAm445QczPeIubySUh9oW
	/xpdIkkJ9BsjCWovbdhvY2kV4KLB9YzUbYYZWLx0WHT4WDURIj0h0xQPCy8YhN4V9s+BzeXFcVC
	qDnwTtIdfUYoQ2vPCkYEXpV3wpcEc9TxuJHxgt9ov5rU81Vl7wSGfGLaQFsyPxmUMwqyaqB5X/K
	yQLNRD89GAC4vliaXE/5WLE4axf7sLKNfGvt+nA/6VR9ZyLOqq+JtqnGhyl1iktLe0bNcQS8LYv
	QcxWk7uhhN11p8WoWmRs+A9clZMNbvuT2UEbSd97nNr8tn2BJ+leoz9siL6qjJBPDmIdhA2aHld
	lM7F3lAgm0/4R4CNAht5FnCjZugHEX5VNjv8UkRI=
X-Received: by 2002:a05:6402:c9e9:b0:6b8:a703:8ffe with SMTP id
 4fb4d7f45d1cf-6bcc04e626dmr5424088a12.5.1796651890090; Mon, 07 Dec 2026
 05:58:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204204400.87468-1-technoboy85@gmail.com> <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
In-Reply-To: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
From: Matteo Croce <technoboy85@gmail.com>
Date: Mon, 7 Dec 2026 14:57:33 +0100
X-Gm-Features: Aa3M54rtZE168Uzn0BOqBIGCfQZXMFLNBb5Y1uQRtuQbSMbDIPgg4Mlzdsc-LZA
Message-ID: <CAFnufp01Ogc+9U6s7WAqZfMWRjgFtTgK=cezc3DQUfMrCaPCQw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno lun 7 dic 2026 alle ore 07:05 Mohsin Bashir
<mohsin.bashr@gmail.com> ha scritto:
>
> It may just be me but somehow I do not see patch-5 in the series.

I received a SMTP error back, I'll do a resend later.

Sorry,
-- 
per aspera ad upstream
