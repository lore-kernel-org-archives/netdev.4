Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796015457;
	b=sHqNvETld5TcfNJSWEk6QMXv51m2WmR6kTV95xvEH9kzALJIS+8QRmCz8DJVmOChF0NZ
	 V/Iil4H2i4b5M9hL0UJMQI52BrjdRIXPaPHjOhFGVk69eQJlglOQM2laaItY92XLWwS1w
	 ABD5dF4ioTo2czAc8mkFIaKQSTZRENG19U3KxJWLpEHRo0Z2ZMsn2eMGdsDaeRdq7g8Nk
	 Q8SVAtJqahnbQ2sX8Es01lhidOSg1ODn6rTrwKBYAaahW3s6RGzBRcP/4ln/Kt37CihS/
	 ESbu+NoupwaFLsvob9N+QL0xi+HAIhYq4CXntO6Fhl0+gyBZWm5B2Xjq2khDe7KDHhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
	b=kqlHnlpuDtj7xaFWFcVZRRP+X3EHbM94kbEu4oocIqvrtoMRIlCmFgpiW6K2WqCzZsTp
	 /khJRHuZZ2pzbpbj9MeyM2TF+DhfGJ1Nyimgs9bZoFHrRTrgt81eWA/HW1OIbE19F+Oyz
	 4Cs6/tTDi3EyQTdbdlWwW6k8VjYfRj1dK6nS8Pu8FUJ4towtVp8R6rop7YYr3IcLBT67v
	 1zHTy3PRREKwNXXgFkqpUTuy+5Jr2Vjp2t86U1a5yqo9FDD/TooM0+ELs4Sa2z7TeljbS
	 aW0WHk1/GXe/hlDNpXghmSrCzCdTL2PnhkrZmfaVuio1ue38wx3MNFVlXQMpjJR+QXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=DXWA1C3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A276D606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A276D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=DXWA1C3m
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-497614c95f0so5562943f8f.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796015455; cv=none;
        d=google.com; s=arc-20260327;
        b=BVlTb74rX7Vy9tuznqVNAj5o6C0MUdJNf07ehYvHG0ZA5yI+pu2s8tzMcEg6uDm1Gb
         jiafQZqe7VB30rHw9sDCJR6zA5H0IySGCgJMNmy36N+NAzEzBm7cHmeUiqhjcsBk7ThQ
         ofbHdvkXGD0+GS/vxmW3l+lNobMEPcJO5JFNLsta+jCf+sAUIckCqsdU3/tAryVrl2o1
         L99dpJ99ZEe4vKODKLexlx7Q0RVRCnR+wi/XCKRCYRfgdZzRStk/9M4tT5Dl13pqmxEe
         6EEUvb8Fu8wtOXnoCRVTsy2AREA4ugVof4LbcOopTd+ChCUYbw7gjNuTtf+WyUtQza9w
         hCQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        fh=RAoOqThH8R9nuhC0vZaAfsrD/ACRfCXVKQKlr7cXcNE=;
        b=W/WpkxqP8z6CUkPa8VeuAYdKvWSSfzyF4uE+pZKdAr4nGMh6+brxe5xrEvjN+9G1C0
         eL3AfKmJMw9nQkxl/VYXXrNVt0onk4j3Irqp3Rjaqh7MLXEb0m9DjnAdVafDAxmEWFFh
         dG+/rinu5ku/1Bb3kNY/lDmMheaEXIKTkADRxpL1WxDUTOHjZRcDYgV7rWD1wTMY63E2
         MGabsPE4mbqFNh/Z4tplbuG/6hqlK6ClMaj1gcRGD/+3i5tejqkNQDmUlbBORdApHyug
         6H4vBgEcLf9vVUfz54A5udoVPa0ST4Vau517TlWpqAYIqm4PR//DRdR+zHWwYWAYGbF3
         urpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796015455; x=1796620255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        b=DXWA1C3m46IaQ0oPqJiflf/GbXBbfl0IIGVy+zT02Rh5VmQi2Wk6EvtHH20vWOKxRa
         xH4LFA/cDd/Y565FPJ1lpI/wpEyXJbXf9ZpLUpDarv41IKHtxGIN8YpsAvEu5g/VhNY9
         PLP9S9HmnjzynyezFIhZCpP6bXx/OSj3ZJGw4OtNk+XYL+njvx/ALOruxo1GuZKO8TY8
         y/kWU80dNotr1QD+nK3JAWUaWQwsa3aa04yV84/pfXPMuFP5CIa39rVfHU7Hsyvgd5uV
         jI5XEYHkZTpzHv8kQOpYchuD/y+FPTJ9eUAzLlO+nrw1UMrM9eKBiXYzEzEsthRdKCrt
         Nc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015455; x=1796620255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        b=2ArirM5l+iY3CVmpXjffmYH9obM+BDpwvJsZDNcILv91WC23919YpZoxM/cIPRjNVE
         quPvmilt6J6pgr4hAGR5otZqlPlSBbaUsHfTcL+SArGNDqYqQZfaq6kxyq2QzAZcWhlF
         EshOp+ycDdKO39A2EQEJAcWRctethZFmLQxcudBOBObbgyTao7c7zkIl1ouwZPyNyMcX
         mLErMdd+GGE7z0alVxKVkZL/auRPI0+VtQOJRwO7O5Jctle0XZvLhuuh6fSos7/kG6N6
         DSotrbVy2U21vABZKzoAgFxTWDFoIxYcsFbW9e1GWHrcuf0fRDyO1znkefws4Xok1C0q
         sbWA==
X-Gm-Message-State: APuU4Z+0Y5AVvbtoQMfnxNkhiZm1Cc2566i2YsLEU2EBPMqoifFx1HaM
	RSIq/RA8tfmsQJAJ0TnxYsULCV9dZZzUwE45J2A1Me9Rxwj1tmi5ymLiyDOgsfLa8QUZj57uYZA
	Ax2P7wECifYhiMMgrPOky4/8I+J0Progqd9CtHqo9lg==
X-Gm-Gg: AZFdTZeFzehH+Z+csxn6/4lFDqqik6VPj2y66YfvACWApih+R0OugsG3VgY/wiFT30u
	CxS2eAqKOstViMyTa48pUKLHkzlii4fNlj/Py9r27Ba8JyxufB8uaOuospq/m6aV8Rv3pg8M8Ab
	w8GVoMqqLsziNlhldZXj0rC77mKFHISM2dei9YcARc1SfByD2mCi5h7HnCraAAdEgdZSzOmhdvv
	4Okx/eUzpxZQ3setb4Bk8WRBNx7sDTiA9oderuqYvj2hUZ9bxWnWPCIMIkTgCieU8gMd2n1Yl6Q
	tCDYH/1/EBD8Zq0QYz/HmTC0cbtJk78i5qogrj7JMnknsJSy8m071mS/kWTHkkTL8sMUjiFQnBh
	Of16ScMbnmxRAXP09roM8vDg292fGwgSCy2tiHkUWEk38GsHynlCtc+GZcW1emOQFHX/vx2amWn
	TC0bMYWNLh1yG9TwG/BWDXPg==
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id
 5b1f17b1804b1-4bb8880988cmr666272315e9.6.1796015454873; Sun, 29 Nov 2026
 21:10:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130040045.41928-1-shubham@octane.security> <179601139230.3305.17038678641072106672@kernel.org>
In-Reply-To: <179601139230.3305.17038678641072106672@kernel.org>
From: Shubham Antil <shubham@octane.security>
Date: Mon, 30 Nov 2026 10:40:43 +0530
X-Gm-Features: Aa3M54om1Pxf0aOhhbhYo2T4AUXgB007KMYtwRr8h_IO3vOZCekj8Yc3_L0I1wA
Message-ID: <CAEBzjKG7sKtYJAsBM9pwfXnwvO7yQc3D_+VRg047zOHyLx_6OQ@mail.gmail.com>
Subject: Re: [PATCH net v9 0/2] nfc: nci: uart: split driver selection fixes
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, gio@octane.security, 
	David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The concurrent driver-selection issue was reproduced at runtime,
rather than only inferred from source inspection.

On an instrumented pre-fix v7.3-rc5 kernel, two simultaneous
`NCIUARTSETDRIVER` calls on the same N_NCI line both returned success
and registered two NFC devices. After closing the line discipline, one
device remained registered. The reproducer did not produce a KASAN
report; its observable symptoms were duplicate registration and a
leaked device.

The registry/module-lifetime race addressed by patch 1 was found
through source inspection and was not reproduced separately.

With this series applied, 20 repeated concurrent-selection tests each
produced one successful call and one `-EBUSY`, and the device count
returned to its baseline after detach. No KASAN, UBSAN, or lockdep
diagnostic was reported.

Regards,
Shubham Antil

On Mon, Nov 30, 2026 at 9:33=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
