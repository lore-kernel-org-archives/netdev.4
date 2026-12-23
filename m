Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022189;
	b=3p8ovtpQdEBi4KGr3gULFMsD0dljgOBAR8pF3uRHjc8zjEG1be4RdlBKrogJmbi1zDYG
	 uaZ3OkG4J+SwgwZXVqzSCa6oTBASMz3GaCqhXvjEC/b7GNq6KCanWPh7MZdnqTyYBUKMi
	 tEFPLCqfxHzdJggZBHXmCX3ahMo4RRlAKScEIkIzQaMpvKNJoGwxvMqt52lDfzEJflU2M
	 nmYlKhlOZKEXkDEzPFduzSRHy0M2siRR3bFLdKUnjYEFSS2pqYHFii+5bx12dgd8wrPF3
	 tch+GNWoR9Bg8JR7Oa+2F4xybCk4ukAyL3AndsSUO9SaD89Oi1QiPCbsv9tmFSYkCuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngLIrQ+qkry36FbMtF6xkNaZ+hFY0HCZv1o3+kN8Mj0=;
	b=NKkqbuB7XxhsphZN/RfB1sGRQFncAaF6SH5qdwWPY2A6P9FCy0lQ7iO4pH1djbUwTIQX
	 kjjVRN/2DzjLLOGzPtzrqvDWWyTjIr4pHz6UQfml3vl1lecOJkkbOslO5CvqWC/SDrlcf
	 1iHIJRlbZ0MbhhQIdnzEsQ1yMN4wMgh+7m9JFTfTIcgWHRTgj5U2kz57jZktlLOHl5wWQ
	 9M6mUFuUZDe3NWG4FR1QNJE+1y+d73SUzCeMpd1TQ1GNUVbZPuPuNpcB25MOeE0Rp19HC
	 o9Z7q4osokHDyZDIgsEgq1Gx4jZhUU416SI13a8DJsUwdbohpFYAW2qbcDVMkwXwEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6vqDWrV;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95EA606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6vqDWrV
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1966105a12.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022187; x=1798626987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngLIrQ+qkry36FbMtF6xkNaZ+hFY0HCZv1o3+kN8Mj0=;
        b=y6vqDWrVs7RToj+zvke5PdwMb4OnMWmp4t9iEd/qsc0oQJWEmwLi3KXNaI6KQbDMU5
         /NWeG9sgi8HR24nl576Ce8hryBVaFCGVbDcMHDfnN+a5ZqF2C4AtFiejabNm6ULjBZip
         KKfYZFNPAy9ylP/suRUff9Wzmh2PO+C439BBEdY+5R46KPRmufS7cC70xzyvT9F+q497
         sI7jmTONTld1V1A4yP6yIop90E4jwOiomfzuehej+BUeoiZXXFywGYd8E2quNwWCKmzq
         shJzHR79tvPMBrFvJNblgGDvHG07oL8obQN4V9dGacGNCgWIhZ3A1M1NuRCZIwH+KFAp
         kkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022187; x=1798626987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngLIrQ+qkry36FbMtF6xkNaZ+hFY0HCZv1o3+kN8Mj0=;
        b=kJmjxr5djwwsihszHQWTW5gO1VYLY6bcXB9sgkYtfQt1Ba+TLp64Heunm3MzZJUGTd
         DwnN6yvlFS6lLKflyMm/4dBnP1+rnXynPjBicz79duuHsq9n4N9UsgaZ+8mjRnFN1RhS
         hlRf6g7ByMYpEoKl4/ZigEQXlilY9RU4VO0RlLW5WVRKofXY7nR3Xa8eEwTdBj7oGbcW
         qkyOQ86O8oVunJ2rao3WP+kQAK4ep3Ssc+jzqauKCUIEPrK9bgeYkSaWb3ZGTkOFqFJT
         VySrOEa7eVY5b3Cgc6/p+eCC7MIdy6BS8gRjjZk0cmVtVrtpq+LHX4a6ciBOZvvsIcWn
         3Ukg==
X-Forwarded-Encrypted: i=1; AL+hErHhtMqsoTWRPoWBJoTj9nm/9GzQcmsD4GNf2mbN7LkT0NbvHm21ScMVikKeP5ZVhR/kWlHO+T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx9ph336vcsslGGGZIzA/k4v7wU7HDccJHMr13p49tahBLrMf0
	CrC9+O2RQl6kbyWC/sYSYw6LrJ/AdgTd8CRAQqDhLkntE8VpEwW5eU8m
X-Gm-Gg: AZFdTZe9585vvqnk+XNFb/LDwFOfBAbXU/+uyvCd1Pxot+sPktF0c92nyVnBK1ov10d
	Zj7VRM8xe+0SUWjGSNnWGrhyvwkpMJNFSZPrw/pAlletYwB77Nmir9qLnMrBvtzMEISbZPa2mnv
	CXJp4gwiMU7dYGOxhmVmkkqYNyhrlSEFmVUSOFInvoDfaSKS8AJhOBs8/re+JQu9jstMSz1KwwG
	2miNc7aM/I/7q272t+MT9RUxQKsqQ2fWbYWXtlY0HfIE3AWlLK2FWGq+XOOhkTpUPsM9wqB9ulH
	soKpYfRlY84jbDiPI8PKAi14+H/EsAWvbzZoQPfOK8Bi1MTMmNPm6Xe2pMz/rlw4ALCVsdg0KTC
	GcQVAbO1qgtEP1nSvBEcTP/P6TeP2wScCfxQ8YL+xVx4eTH1t9BLfk+4FLp2q0qVc6kS/KucpKx
	9IP+adTx+rBgrLHonnznGRV4DelRhCi2hyCnJ/klxFD4HEBS3KX8n8r1yExDAPhluShq5TWKux9
	1FfO5v/IYYcwQw8Vz+9DhL9sDxl6TluJTaS/YZzesCL6E3isbFdDHJL6X2mmGjmva5udHGQSCqi
	Z5CwyGOymg3P7S62zL8fxuGcpA1pTuTd7L94xD+aURfv3mEQldfC7175p1ycYg==
X-Received: by 2002:a05:6402:270e:b0:6cf:2d47:587 with SMTP id 4fb4d7f45d1cf-6d2fed382a4mr3359329a12.15.1798022186695;
        Wed, 23 Dec 2026 02:36:26 -0800 (PST)
Received: from theodors-laptop.. ([5.255.118.7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a5f1sm2731853a12.1.2026.12.23.02.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:36:26 -0800 (PST)
From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>,
	wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Subject: Re: [PATCH net v2] wireguard: device: wait for receive processing in wg_stop()
Date: Wed, 23 Dec 2026 13:36:14 +0300
Message-Id: <20261223103614.416980-1-theodorlarionov@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179750489398.3147.3225768221679609280@kernel.org>
References: <20261215075220.973519-1-theodorlarionov@gmail.com> <179750489398.3147.3225768221679609280@kernel.org>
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

On Thu, Dec 17, 2026 at 10:54 AM <netdev-bot+sashiko@kernel.org> wrote:
> Can this leave decrypted skbs stranded in peer->rx_queue?

Yes, napi_disable() can complete a poll that still has packets queued,
and with the sockets gone nothing reschedules it. v3 drops the wg_stop()
changes and frees the stats after priv_destructor() in the core:
https://lore.kernel.org/netdev/20261223102725.383490-1-theodorlarionov@gmail.com/

pw-bot: cr
