Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860135;
	b=aerH9jPouWC9RTKgwq/xLKsBhL0cfEGnRiO5wSYy86+8Ozxyo5jY3TAQfDcGYmPQhYXm
	 Et/3eR5AbEOMdzKuFOvOchhqZMLbmS8RhXtkQSacHGiHc5SWQ4W6juKHMAXtYAMgW2DR9
	 24jbv+Uvaz3mK0ymyuqiiEwTC18GWUXt/Wj1JeAu+1Xr/RzR5harEi3XiTvIX7VWN/4RW
	 LAiTMAYT1Tiw+UmHWe4CbsZTeBAMZJ7bZYj5LggdSmI8CIZ1A8UC11Z+ytyaeb876zF0b
	 UWLQoSSFh9ktpelpcBlJauVSSRJr9Qz8xJViixiIrV9r42g5i6bYoRWyxcWE79VqfXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bncsyqpsGRJdTRiRDq8JsEmotFUTmcct5R5VMsPLVmM=;
	b=hG2IbFNKUt7zF0gvTD4v46YV2dGjOvJa3mWBuSzCWDHIZy8VfIZN61o3tf7JB0ibiuW8
	 eaV9LVW1DUIDg/X/fJG0ZqMnzhS/4/vDwXcgsJzcg09rYutQj5KAjxkpAdk9Ng96Rny9+
	 mrLchgImbGIUwpXHDcY1+MpA/qS/B+7itzJKHG9Ap7ccvE2xxQZ4k98C69um2h+UQN0CY
	 uKSHlqxjZcrls+QMNlozwV3uhJbosAP9lJ0DbiPo/P9UMxlJshxyvBceiYXOnhA3xReeJ
	 zFPqr6ZAQiY2vxwrFqkApJipwI2WGqpV+VKZwH3EJlgRz9V190E/BM1ysqIcM21aJkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tf5x7+oZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A94606A33B
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A94606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tf5x7+oZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so1538718eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:35:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860134; cv=none;
        d=google.com; s=arc-20260327;
        b=J/KNIRrWoCM4yKV5vXOszk66OPykFLrFmZlRh2X5DDX/difX5BzTOxwmnKAjNbYc7u
         rmV3YyzEe7tXHsr4fZoj1YwGcahomauw7EGXmq4YJgl1NJvTVDjQjqqFNkMlhIYhRuJ5
         YefwYi9VlmHN4aRencBYekHAAf0zT4wGGCWi4LkFiB/UkbtW3wJNcGuEyuxXzUAF4/Sg
         w5jlGZMkoKGUJj8tC4UjwrCbhFknT7guutvLWytXnaQHcBJaROTOEhiqMbBfxUCTM1hb
         mfl65VHvplJlb79xVpGb499L84PcqzpZAtQMmWSx7fDh0krLFMfSpZzvGQz9OQh48gpP
         qN6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bncsyqpsGRJdTRiRDq8JsEmotFUTmcct5R5VMsPLVmM=;
        fh=fuN8gy7zxL5c5yeuuFvyQc/Dfj5SRQ8ct2P9Kjl3rso=;
        b=Whb9kWeE6h0+0s6d00z8Z+6m9Suc9cr4dZ62QLZkt82vyl2hhDrRs2YuHxSW8Rcj9S
         1BI8AOhe2pxWw6z0irdg4ktGiODvO1Z0DqNIjlNAR7/F5ENpxgtjA5tICQf5XJfZTJSJ
         jeWagN4Z4gCSXrQ8TNv9+FWiqXP2bCsow8Q05URA0hm6p1dynBmWekFbgFkqDu2h0oOW
         /OKLXgWBUrG0khF9q03ZCRsbruDsTSxIc83Dlk+0rltX91rKBxUmNav1wV/UINthADnV
         5YZZmMRIyvqWpVhTgzRVvm2DVcOjVoLgXR2EVJFrdpznfgDvdLY6RxObU5M6g4un/OmH
         X7UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860134; x=1798464934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bncsyqpsGRJdTRiRDq8JsEmotFUTmcct5R5VMsPLVmM=;
        b=Tf5x7+oZswBBzcL99SNN1IBvaRV9E/p7sNQloXgfHPOCQfqeBWR7ft5Kyk13chdaU0
         Or6m/Pef+BaDh5LvN2Jhs77gNyUUW3eVJNdK2fnidanKfzFReLkL2CYcXSwsM8G6cE+S
         QjdT7xFEEsHweFH6MoDlw9CfRTwP8HnH4LXaqvfRsRdYZhh43ICK8PATclt2tIinAUHC
         S/uppeUrLm2FZ26I1VVO2Gqpc1l9/RGB481Av1sLkL6rt3ATVtZn75XjFVR7LVTpiIHn
         V8JchePO45HfrrUHQpRmLpQMMfrbeEYTzCtAnYgqdcfVUNIOeqhgxjvIxfiZRNd1HuMs
         NMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860134; x=1798464934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bncsyqpsGRJdTRiRDq8JsEmotFUTmcct5R5VMsPLVmM=;
        b=rW/rKY5bTVcy8oWfgUkB7sUztikw6iDEYytbKGtLADMxvhUgPiWXyaRS8FxTj9wcUo
         uZTgYnKdziukP0zLGixypXftHHOXkZB/zY/iTERG7LW2olGz2EAUq732MJWMVUAUeWAM
         RKahGUes76jBaVmkWD+DSn9fiTqrt2qRU3wXD882MlQVdNPCHguuULz/2OnE+h1T9yU7
         TWfpUhJMIE0GrJRcMhFqQPD0aA5pPRYgj2pA9CCdHxwUtc8DknLWZK4HEI23FR5HxuM3
         Tqq9wSE9yssqXYA4bqCvS2Ur9Ych/9pjXy8nWl5uvvdYHOyx3cdLxPX1sh8O/Kokdak4
         rVTw==
X-Forwarded-Encrypted: i=1; AL+hErEoH4Zu17+pXNfEnC3y8xppGZJ9YyBglz591B03uPfIVWHY3ZZ1RuJh4dKn/ULcewBew25/Z4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHwx2Nxo3QJElT8DQadl3eFCdxifZaqqB2YKFbtzRDsZXbW4Ae
	YXY8G1LEVVZt9cE5sD1MB4QgS8yrZPXh/1HiLu0LGzO/vbHqx+A75YCaGknmhsFRo/950qg/JKS
	zl8R0UApWkgBwXKwObxgzhk2+SiSxuGg=
X-Gm-Gg: AZFdTZcKLLyJp6wljt0SDFNcVQAI4kkQhO+LkOSkiR7PkD12qdPqZkH3VhgE0bNs2Si
	0Xj51yQaIYgsj/i+zTDdPEO1eQCaG90SFjVQnrJMmAJU/y1dNN8kFzziGHVeKrV2fxpEh5hPKqU
	U+Nk298a2knutXOqUyoVr8NmqO9G1qK+Iw2gKyM0I/69i2w7yar8qHty7yJ76ZaE3t1yKkyWmsh
	9JnmNx8arTv4L9xRYs3IYxFEbtbYRDe3GsKfXDcHQMd7wBDQb05Rs75Q0huXH47AcQ9RK9wh6Ym
	6CyZQfrkMGu5QxC9CWYpgNOnRdg6YqHJ3yRFxowsu53s5W7vSI8cibbI1ncARocYiZSTMHlnQMU
	zBmoKTTVV0RUXKJ7lltJ9KcDUVnPq4eVnCLBJ2SLCtdczcSECeHNPLHlwiSvFbyRAliQQMq5mTk
	GOX9yOnFD69xlBbVBiejDldgIATMsJ/zge5pujka62MLTjcf02SQ==
X-Received: by 2002:a05:7300:5410:b0:387:4952:474c with SMTP id
 5a478bee46e88-38a9a330797mr10959455eec.21.1797860133777; Mon, 21 Dec 2026
 05:35:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221075319.1852612-1-stas2z@gmail.com> <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
 <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com> <915602af-3a49-4638-adb2-a798865b9483@lunn.ch>
In-Reply-To: <915602af-3a49-4638-adb2-a798865b9483@lunn.ch>
From: Alexey Golyshin <stas2z@gmail.com>
Date: Mon, 21 Dec 2026 16:35:21 +0300
X-Gm-Features: Aa3M54q9CIDwlCFof5_D6pWj-a9xx66GC2Ng3JzcA3j35wx8ZaOJYQ4ft7iMiOc
Message-ID: <CADpXU7PjOxM9i3xcxrVBY4_RaLoRHpaHp+FxHNoD_BALveqDBw@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link user ports
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>, netdev@vger.kernel.org, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Yongzhao Chen <yongzhao.derek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 15:15, And=
rew Lunn <andrew@lunn.ch>:
>
> > Should I send a v2 with the stable Cc tag, or can it
> > be added when applying the patch?
> >
> > Alexey
>
> I _think_ you can add it by replying to the email and putting it on a
> line of its own. A Cc: tag is not that different to a Reviewed-by:
> tag. You have the subject line correct, so the CI system would of run
> the tests on the correct tree.

Ok, lets give it a try)
Cc: stable@vger.kernel.org

Alexey

>
>     Andrew
