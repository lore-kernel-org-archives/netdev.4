Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894135;
	b=yZdnXAGG2CeAHK+n50j6oaEyOckgrqmVNetHGGCHZcR1b1m3AyONpVS6DjAindxsWXjC
	 k8q0nkAFbIcBdXgddrvZ8dnrbdF0GVFvGxnzsxgkTerlyW5UgcJM6KVcPFsGbe5jw285f
	 3e75RNjDDdQIWIUmvnzcongO10Aw/n566R/MsxSqhJJ7ZX5nlpuYzQ6SsSVZbhaiFLnSo
	 9niUf70MkvzuuodkNFVs3xXXvo4lCCmAkuwQAImao9f68A6EqMIh/Z3tOnGeuY1aFJcHV
	 gEAaW85HbBlZCs9sVEeOtgqqos3njSEu6jQgpJts9r72Wi3ilntik4LD+RlfQwlsdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
	b=I//9Ba0Un88DOaGQsqElveg6Td2KQS3Wox3toLWJmDXdbqOwNReE2kC/Lf01VcPvmLSg
	 K7yEc/R/ivoYNQl6RccBSPPy3BzZdeOBTgsKa4t6cFOwPzYG7iWvkUMjpb5BVMJg0dPdC
	 I2aKRZBuVQnKrttP6SPI1SEGf0lhDcVvWSs3Q/AiBy/IqwYFR3mPKqQb7FfoLdyWJR3CQ
	 pFckBiIR/KkjNy8V2zAP1KtOsBvhdgah17UGQR9Bd5jTRqmHEVN6q2frENgNsNM8gkjub
	 H3Y+IQBnMfcmVo6ten60AKtcSf5KvV4NeQ4H1vcnqh9gbuc/3ewQMPxkhHpo+4mYhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Sryt0GQf;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35C4606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35C4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Sryt0GQf
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5cd9b3131so208197c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894134; x=1797498934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
        b=Sryt0GQfjLAB2ioI+wVp03Z3bqnT3x4uiNdRyPiX/YhUEuXe2aZ33Cfg0o6Jl3T5vZ
         +YohsFW84R2SogwWYH7HyL173KkX5wWtqAsgiZSgA2VV7tcAbY4qSQ8cVOyapXF+KvoD
         eR7b7xT4BlJ1ckQX0ACR0zY1vspDaUAnU8wJ06hPebauH7ruSALPzuAhzSFkWCiTUAVI
         xk+EeBV0oNIgLXVKLRaJ+glYiJ8ZNtLDSSjC4qIJ/DoesXFb/rHXrJ3vBjv8idd4yS0k
         Idlg+6jnA8LgWccyARhTV7z1nOvWq0a1+7Saz4+IySeJiuGAUQzbssCSc2y86NODN38t
         r8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894134; x=1797498934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkLnvfsO6pecB35XjE42weMWOFb6O5/ExAyCKcKXJ3c=;
        b=TswPZ0C2XnGh0y5ZjzzT7JK2a45RWbhEB1EKEa71YJ+WLuUOb/u3pJqNRG5dbxeUZd
         aZnk1uEhZRji5gXaV0nqOkNrjtkp3wWcTSzvK5IposPYxpI/0WOfkJihDCdBnqmJ6UFK
         nTPiYqGctgif0mkP8jYYcyBh7NzvpHjHu21uUxvXPfS4FOnuV0FsepyPF5mHEpSKZHWD
         41hGaNW1/GH2wA9sfGjfNqhAANP0fX6o2ZK0qQkRCjBXZ8RchonrMP+O+BAJa+9Ry9Li
         GbTVlJma/oxvz0bmrw0S55fsXgZOoyrfrP5keCV9i0jb/E6OnFoe7sFq8K/+9aQHnuyn
         fkvA==
X-Forwarded-Encrypted: i=1; AL+hErHDO9kS8Cm2ygGC//LWjU6tUWs+3qK/Bu5nc2peNXcMtVC0CfPasT/bMzKeOOwd5NGXLQM6YtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYEbWS2qW4DBHOFZmpCPx7g8MjvdTKehIl8G6ddrKzy8D84kmD
	82ffgnhJTmxf1GSakYufgnHF2VI9mTwdQq3JC8hDEtlZWsW252BXA9GC+rgOodotCUU=
X-Gm-Gg: AZFdTZeovDX9tJIuwlgKKruI9Sm03wiJA7ohhyuWnWVTQOt6uftHUP7NbN2BOXoW+zW
	ceCMulALOjf+7YCxe/sl05XnToa2mmr6jymUhc2xLA8+2g6IVHMcW7LqEZL85/ycTNolhlsaNNJ
	NHj1fjG+1ZSUPSnqVkaG9fA96OPDOx8eDAaSXeaX89GgJSg/Rny1QYA2TXlssx87ijjauvIBaa8
	tZ9V6PwGBus+xd4HiDpCZIbg5xm/76fu8cmPCnVL+BTxQlZqhjrmGdfceeYMuDz4x2Uyy+Omkz3
	URON1rnDS0WnCNy1tDQOtiZCs3ylUgnRqWWQRQ+HaGQUQQ7k/gV20K/wE3l6Kvj8awH2ylmKkMA
	Y5zLOYSH0Uj54b003gQhjRvrlknSrTLdLmfAqnZGWz45TKsO5MDt1VLvSdysfB0zZHtqlcRRn6m
	xiD26+XkqgBSS7YkudAaB54+a6Py1/Ksz2Le+6sHYm0TtQCdc7mWLHvAfb8vZcXHFqMhmMdWvxO
	blbdJ+cDXVW+PUD68zWQdilzBektw2oAxEMdLlsW/R6EkjMIE8JeuEwoWN5aeFGGRyK0xZUu7Pv
	IWlZZow3BbroiHuqjuvmPKaUdHidEwW4glJm/xb/mJRcAZk0VuT+YOC+L9O2T4JuLh5NKfUI86U
	4itspySzZOdoRapU9IYfw6NuU/gg=
X-Received: by 2002:a05:693c:4154:10b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389ccb89f9emr2205849eec.6.1796894133592;
        Thu, 10 Dec 2026 01:15:33 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm14614290c88.13.2026.12.10.01.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:15:32 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: pabeni@redhat.com
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v5 2/3] amt: bound the source-state work of one Membership Update
Date: Thu, 10 Dec 2026 09:15:29 +0000
Message-ID: <20261210091531.4033687-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
References: <20261130095059.1301582-1-omar@blockcast.net> <20261130095059.1301582-3-omar@blockcast.net> <9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com>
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

On Wed, 9 Dec 2026 11:48:33 +0100, Paolo Abeni wrote:

Agreed, will fix in v6.

pw-bot: cr
