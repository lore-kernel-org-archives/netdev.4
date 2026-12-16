Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391693;
	b=47HjkGP/U8UQg3JnIlJTfIdO5RfTOM/TVVAn/lD8gaUA3f9JSodRKVIeNarrI9bFwn0C
	 1zoaCckgwX+DtJE0MAp8Sz2f64kZdfixd79BmZvieyw0zf0jHBhtQrOEnYkhoyEyRXW3k
	 HuxNpgILEcA6x5rwr1BkpNP+MwlkAkwQBWd2TDKZWykH0SV4Jyb4YntNI24xh5ZbDILa5
	 4miBZlRMNSkF/LmJP/JFSb8xQPkUsEEsEr2A7Vsqedimmzsk0l58QBRCR5Au0lDfUKkY+
	 df4w+/kedxBfPPzL5T9BqkfHtyvnL/CBS5JFaNqbuUxWoQw83MOO/K4f2o1B3uRhAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
	b=cB6kIRLRWtyOhT2YBYXghZYgAq+ix/VM+uXv0T45VVCkCnRknzmrrtk7oi7KSCSqtv7v
	 AX3xqwep7EK2Qcw4ndCustLoBnXJ17AZmTntlQ0Sd+kGu47dgPKEigB8dFb1mlJ7eoQE7
	 fBbLgYI11NZYA02GgCCNua2M1Yp3O97K+EOyaGGHZrG9jKuvA/rV+IoOa52020J92Q1g2
	 4d/1Ndlp/wSM6/ukls3XH0lC7pZbyIsv6vw0jX/fs00kXWHa3jvEvjJDis7NuoWJ/ek9k
	 fkXckoPhgEHUYHqoKh7526cl1cmTPXyidqHG5q18JjlDi3wCXMYsLquGKnXKKe1BAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VU5uaro1;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397D2606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VU5uaro1
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so24577671cf.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391692; x=1797996492; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
        b=VU5uaro1Cpc8ROsEzx2tdPxvCxyrZLoVQEfDqsF9hcCZxK8MO3Q+Z12chKLpfD9Jdc
         Hk6ozESqYnbsyFI8wmUQZvridVUyed/1i6pQQV8cq8MRX8aGD5hbxRRk1lm1RThZv1G7
         YGW8wixw6LiE319BGspgqYgnxmmLAuNH16KyjVOzSYPE4Qx3WsbRDSeCpBfmRythMSFw
         yIHZWoGJOueW1jpOE6jny6nleT/+C9uGbk+iev6sZqvUXk7XLFRdNjOzJ6Zum9gxNh6F
         yWmx8o+XgNLllID9dVzzANyYZH4l7aBKOwbKD7UFbT+84zBLsacyy49DOxO8D2u9BASf
         4ufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391692; x=1797996492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
        b=Hlszz1VWa5olwGRL/2fP/ypb4Oshr5okm70cZoyo4CqIWw7s1Ftewp8M5cFoFYFH1v
         PBNUudMpkj0X9a73e8I2SQ6Y4YnUhPAVlvM5k38MZBo3PMFsrC4T2rPl172CCrOak1bb
         9TFIy2+/Mgx/3eYik0PUbx/7w4ezqmwdgzYASuPNEt+Fb7zt+gX2Xvc+QDPx7vsK/eo7
         qtXNvrz3eU5o4j3iu3ZI3dIuQb0WK8G+qaI+lvOUhAd8O0Rwtkx56jpMQwwXptWFO9oW
         LnEu2NwPX49KW/83hnuEd5CrKAPmsTrkD9BWqm/v2Udjc7YPlwUpYJVy7gMsc58DlG/s
         OHsQ==
X-Forwarded-Encrypted: i=1; AL+hErHphS2ojNb3Oodsiq0Ts9CKxJ0n6iuDg/9iVksIMlJhzXDlaOnghr+0YvAO02ftyeXnaZv2q0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzZ9cRT4JhN02bgLTSFfwpdL/MnFA8SYPqBLaA6fjowDIQJ2r9
	hIU1zA2hJj8GYUZq/VPBUxyFkRg75uQAe8rE9IWwOcbzsqTvnLWQSjZVwmPf0TsIYbF1U+NYOSs
	stG3v0SzQlQ==
X-Received: from qtboe3-n2.prod.google.com ([2002:a05:622a:6f03:20b0:560:21f6:f168])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:e41a:b0:55d:3350:d262
 with SMTP id d75a77b69052e-5603de09b8bmr21938721cf.52.1797391691976; Tue, 15
 Dec 2026 19:28:11 -0800 (PST)
Date: Tue, 15 Dec 2026 22:28:11 -0500
In-Reply-To: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
Message-ID: <willemb.1410cd35bcf8@google.com>
Subject: Re: [PATCH net] net: octeontx2-af: Fix potential NULL access during
 reporter cleanup
From: Willem de Bruijn <willemb@google.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, sgoutham@marvell.com
Cc: rkannoth@marvell.com, gakula@marvell.com, sbhatta@marvell.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, jerinj@marvell.com, 
	george.cherian@marvell.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Guangshuo Li wrote:
> Reporter setup can fail before allocating either reporter container.
> The shared error path still destroys both containers and dereferences
> their RAS reporter pointers.
> 
> Check each container before accessing its reporter fields.
> 
> Fixes: f1168d1e207c ("octeontx2-af: Add devlink health reporters for NPA")
> Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Both NULL checks are already fixed in net-next by commit 6c31585fe795
("octeontx2-af: Fix partial NPA health reporter cleanup"), which also
handles the partial NPA reporter leaks, so this patch is not needed.
