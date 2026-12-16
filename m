Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392553;
	b=NIhdp7uPbj+4rXTYq/T80oy65DDp4DrTnzGjdY0jjMdTukeYLwhxpvJnyp8/B5snZwlV
	 bIFjr9o2l0rL7LRNvUSJAgru0Ht+mKt/KHaO+DojilgK/70BojH4T8KY4tNgvbSRra2AX
	 cXggD7pDnLpPOHjC3+BQ0K+p4EHbNPTZERWgexph1WXII6gisO4IjKzFjz5YMd9P3r54g
	 GkY2l05y0ivijwlu0+28yBdFlDQyK0PbBl8L1QOfSbm6UzGncSAf1QZHOZXSloXUHs8tj
	 oYsdkVUNrVqNQ3z5eb1oIJQy4ehlNHL2yZc5ktahS7NsKQm0/fc5u8k65OZwAVs8a6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
	b=iZWq+XFRHQ/T55v3BuuE0vjkpqDjf5QNXOF4HecvumOMzbFXp9c8BPnW6wj74EsuGxdd
	 a0TPmF+hyOHDi4/cs/ZY19rGHwUjfWwJqxvOTASxl67X4hjoeMpoz3T2gNqiVzkgF5Wlu
	 mfzdYTnJT0FMcdcPb1O5kdQb5nfGy1MWApNSRcb0ZJ1KA2d78s3s6g7Ta9d9yCJDS5uIm
	 ioUzSTZHowVWuyYYnNP3lH2360qVW9nXPlzoUGqYV5HSFVCHZpfJ63qzj9H1cXAqonWGi
	 R+6nNL7mmPUiFCVg65D6LoXya0puOzzwaVwCINVMow63hEVLlMIhFqXsJdzZYzm8CIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF74606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd972129so30112116d6.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392552; x=1797997352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=OWN7gcTJ9iITJ61LB1jB+bNiGz1H4fXaD+5FM1Kny6/esLzbbOhlxHlqlyteTeh+Dc
         2O5tgmzUYuRjYwA+4sG6TxTCZuBAbIe1CYgs2aBtGbOmvIwA8miH6e9zHcYJe6geqrnz
         DM5U/EuafLKaBqsjPlWuvla+Yo4XB+73roM9/hoQ+5ljflLy12hRIYCxQkAug1Ks+gvH
         sMV6UnyMYiPwPeLP0BZXA0kOLUt21S/BEjUvAjLZqbWYexAaSAjZmRU1wn+IQzjDf+UE
         jkVKXfznZmkGZUbu+QKqMACTKQF6Z3Z/vIBmMhKYG/pI/R9EsFNBiJIZRxD7N6SunhFD
         oyaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392552; x=1797997352;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=fK7/VuUHT9o5hjYmnLjbZF4Gn5EvAV7fatT3xczpWXFLivBiIS++eUeAhCXYVHq4DH
         Bc0wILYtAAhBw4o4kZx3XEH35jl7gV7Kt1VhCbwtb/M+7Jg5MK1J1jD0ldqqL74G5IPz
         gGbeb3BLhAE3V7GnhuMn6P9Fr6L2fEukVbabBilgGbi2ZGPtOEFjDHx7bTo07Q9oySFQ
         PhNSzEesUe9K6GiT4N6/E2Oo5R8sVD8xWov+h/lVo9OwYKQFrs7EBN7piTN1Ca/oNozL
         Ef37A0Q+qNOD4wOU3eC3DSBVAc8WqAcXHW0YDewKQj04y0W/GCro+KESnT2uBYOCc5q9
         UAow==
X-Forwarded-Encrypted: i=1; AL+hErFdc0neMdTElIzWYNOLnwRTVxZ9lIloRbnrth4A+6c2c5UhPxYgKWGWhEVX8L6IAG61TwQTr6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCMtGzE0azghC9bk2gKG2Rc9sCCl3goyrKSUlxvcUf8y301GYV
	xahQdG97+Zwv9Ni+QsGs5tkfiZE36GReXaPh8G4nhPSryE38R1kfqdjaCYFb31VIpXJbCf6XoEh
	bVAuGE6A27g==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8595:b0:533:2feb:9fe0
 with SMTP id d75a77b69052e-5603dd14ee1mr23894091cf.31.1797392551612; Tue, 15
 Dec 2026 19:42:31 -0800 (PST)
Date: Tue, 15 Dec 2026 22:42:30 -0500
In-Reply-To: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
 <179725916162.3136.2291633406072185535@kernel.org> <20261214145758.46713-1-muralikrishna2444b@gmail.com>
Message-ID: <willemb.3679170a7194d@google.com>
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
From: Willem de Bruijn <willemb@google.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Murali Krishna wrote:
> On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > - [Medium] Running the new qrtr_endpoint selftest on a board with an IP=
A
> >   modem resets IPA's record of the modem's QMI state, and the patch put=
s=E2=80=A6
>=20
> This depends on the ipa_qmi.c fix [1]; please apply it after that.
>=20
> [1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@g=
mail.com

> Applying this net-next patch after PW #1236797 does not resolve the IPA
> QMI reset hazard: that series targets net (not net-next), is unreviewed,
> and still has unanswered Sashiko Medium bugs (dropped early modem BYE and
> an unlocked modem_sq race) needing a respin. Please fix and land
> ipa_qmi.c first and repost v7.

pw-bot: cr
