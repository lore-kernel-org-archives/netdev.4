Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402063;
	b=n30gq/49RmhTCfUlx/nkKhkaNMAL4OJ5nSGscrAZCzZxrExqeDLFP+uJn4o4sHs8nQKu
	 teHjHEhi7QeHqyYc6+L7tFq6ImJGaABfZh4NEfPiaR2dslqYH7pm9qmpTMHR4+Efl0yHJ
	 ECW4DwWdgA/7zukXFEFkBj3QY27eDaiwbNsUibb4p2v2IXZjlcmcjs502eTHxnknNdkdn
	 aIPd3Gn0OJsz3o5iWcJ//y/oJCazUGivg/ZMRU3bcOgvfFNJd6pzdhdnD3D7lpp+SPRkJ
	 UF1dYdlZlT8jL1vnrt28OGt+11P8jr0eIe7/RhluBI5L2wMBVhIlAtxmVbI4Y7olf4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
	b=PnZiQ1+ekK57HllM0ZO3i0ERIr1M/pmcBGLFTfIpfNabAUeAsemsHcIoORExAipCFpS7
	 IVLGOgg1yfKt5tLQH/mx/8spuzdEnxsrL/eIVeIFJJfxfbzhuRoQh1Mq0GPm0gWJEJ0os
	 /hM/0HXL40EQ8j2cYL5iY7cKOxsylONpBxzvxP3VH6fnkocMAlE4LgiIHlCfN1/e0BdL9
	 /F60Ba9Vc7QAypusepV3FTB4ULv73aK3wkQCIMmkYfWnRGm9gyiG1W2WG/4Oo3YMYXngY
	 LYFXhR9EoG+2hiM7Nx7WY7UY+mOFasaAnakaRFQELksxlkmcmFr0FX7lR0hc/pInvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48858606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48858606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eU1jGhlQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1259522f8f.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402062; x=1797006862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=eU1jGhlQLD1j80+AH5iJeneVsyPdu2oHEOPItv3tFTZ5TWK6dMtgvpSbHQbAldLI4y
         gsvvMqI5G353YuJfQisEV24i3ug/1f3la6ONBWsadYS3Tg4oynikTEywfMauhNuaQOhI
         2yq9j4SgaMEd/b2vNO3wtFI3faWinOcIrjCTsqNp4h6pnICqzNoRyakQJCGJmiVpFTCK
         xVhe+ldM7SKrbxWRXuDfAxmknRQ6lxsBUw71sPLQilhd7L1fGkX3oMORzZZjG3hlcVSD
         mbanAr0bbpvAPjJbI0xGnr7R0+vpneYut/EbD8+Y2dVDLo2NdK761uREZk8xzI9wieu1
         Hd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402062; x=1797006862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxSK7AbZQ8dDJEzDAtUez3QcLaqDq/mUaU05FUoPb60=;
        b=eZhLFv7a+b88dQ1q4ymOmcK/x2SlxcpyhhKDZ7jNXbqSi0beno23oFmniODbNvh7zo
         rhex4JSOkABNxuHFoTIZe+Z3kWgh/bi0Ka7cEaRFjiNb+WPeLSERN4zlQOxlQEXs1LKe
         C2b0Y1iBMBxo3OXQkZFmLHjvyEj7lklSwtPf+3OPBFx8dj0NHHhc1D+5HeAhL3BBh0jV
         kGItFvHyAyMAJC2Q8JgcqLNocMncOeBtXA+hpGC9WRAevDPhtp7aHO2dm87Ja4ge+Aii
         vaPAI48PMxxw2PKsC0ASlyOwPdiQ5k018wU3JGEIM6XiGnPx1DHL/MCGYtcMSC1N8yZV
         kmeg==
X-Forwarded-Encrypted: i=1; AL+hErF26gT2PRbMu0haYfKJpdazwbSqO0w9z3Kk49ielbhY86uF4+a20+HQ9vXSGxjNw7O+kpPqsIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uES8SOWiQUepgSfCf6YLMuPgp+l4gKa4i0xlIPrzg9krCgl0cEd
	0db+mDJd7PR82oExSpimi+E4nGWwJcmR/GYrp0kpc/7mwhrSA+xzt0oY
X-Gm-Gg: AZFdTZdLFukDOTLOM4TRnVTclYf5SPQC+HPk9ZdwIQXHkIhqm6773r8r91DRQo2fD+3
	WaJIQf6EbSPd8odQ951bTOxvWjLv+1aWXcVwYfghoSBoa+dO143MMvhLmh6i1k8uydwyyMlcloK
	VKN5ZPPQ4O+/KVNdwH/CQddEjs2PbVf4G3kW3/PEDAEZSnPxAeuNL/kel4x2dJLxRmsPjaoZp+m
	pzkFd1kFFj6HQg1LB4q6t67KeK78Ay9+vZgX+dN2Nvs5/yaU/jhUIO2+qXe4AdTlYnqx5/oJbOa
	5mjTEtU/Me4wkuwlywHx0DCKC4lmEwUKEA2T2egXyohdupFQqtAxO594oZkLhk8eMkgSs5ec5Q0
	B/kNWY5hqtmbG6O/Bb6WORgjqjEvlVGgDQFrYzBKz/y7UWaeIGm+wZj8fA6jake8XFbjlgh9jh3
	CagFp1qCn/BjuN+ubCJseL5Fl7nDCZeiNJojdX8MdsP9t4U9slyOjrr1jMCGvdpPBld2teB620G
	oUmjuFKgLSk1zicR2d725c926IdFc/rm7KTtk9gf1W26jKuuNi+a4El8OX1ZLCMKxzJx++LwyoS
	od+E8tP736vybFEvbAW55oAM+aVfWRyR0rA=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr4848430f8f.0.1796402061444;
        Fri, 04 Dec 2026 08:34:21 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:3cac:bfe6:82fe:6d6b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6312570f8f.36.2026.12.04.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:34:20 -0800 (PST)
From: luca.boccassi@gmail.com
To: paul@paul-moore.com
Cc: andrii@kernel.org,
	ast@kernel.org,
	bpf@vger.kernel.org,
	casey@schaufler-ca.com,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	gnoack@google.com,
	haoluo@google.com,
	jmorris@namei.org,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	kuni1840@gmail.com,
	kuniyu@google.com,
	linux-security-module@vger.kernel.org,
	martin.lau@linux.dev,
	memxor@gmail.com,
	mic@digikod.net,
	netdev@vger.kernel.org,
	omosnace@redhat.com,
	sdf@fomichev.me,
	selinux@vger.kernel.org,
	serge@hallyn.com,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	yonghong.song@linux.dev,
	brauner@kernel.org
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter SCM_RIGHTS at sendmsg()
Date: Fri,  4 Dec 2026 16:34:05 +0000
Message-ID: <20261204163412.988198-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kuniyuki,

Is there any update on this series? It turns out it's something we really, really need in systemd as well...

Thanks
