Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983088;
	b=B31GW6gLUnIYlQyyco4xwOpNemmYVWRuBCRpdS8vEl4iucMh/qdhX9KZVDdnm1dwgims
	 8FWQaTNRdK3Q2tlijIMy91GAzql+zq5XZzNIUi7mvESBch0tVJ8BPyUn/pGdPhXl9v85I
	 fqEC5mbQOTfU0svgoYF/JMZ8IYQTCb2/EpyyLCIg2LxFtz9cFExYgZEyXCDr0BjuNDAjz
	 Q6Y3vzyU/vWadgVJvRl8970my3EwLHtPQeYIigh3NU/WSkLEP+9cP74jTU5mucV4PH93Y
	 B9ZUYFXmLpbXSV2gOBE7Yxo+d3Ax1/C+MLhiSXJVvgEk3++LQ2fbUMwmsr6uqCLtgDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5E095TvcVAeftnBAJ49TXMPv6ITrjeU6sz6hshRdNhA=;
	b=kMkHct38s9ZDnC/dADlNIuGQmYqJa/wz8Bv5BRQRpISJeP0RgmLcmJ6Sm5uFKhWk6u/v
	 IN9L93n2USLMz0e8jMuWQ6x6aJ2sobQY2m/jNrjLieb9jlfDca62HuJ8hshswhLOFhJOg
	 wMt2O2RzHLEC3YWdhylOWVl0e34boHo9n1zpL7P/UKr4rdCWRkvRk12DeEbGZDmh1N7He
	 mr9dmNDbl4GaB4HTmOCNeJCbCfYYObTtiB/x7xjJEpGdDw/0P2+9Hnv9yeLNZGINsFdLw
	 QXy2T5dA9XUWsqvX8WSGQgU4hSr7zb+k6hmr0My7OzxTVAEsOorPF/0ULtulyUnCpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVbIbCTA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221CC606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVbIbCTA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5956A1F000D9;
	Tue, 22 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983087;
	bh=5E095TvcVAeftnBAJ49TXMPv6ITrjeU6sz6hshRdNhA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CVbIbCTARJTnIKjxIMSIQW4NJ/SWlgnkXUuSKa0h1J3LDLlm7RKZhmDPMkAJi4NkE
	 CB6tLBTaKhEFFuWaB0Lj/QmVJySVhGAaoJ5K0hq8YPUzlakSFNtK5/Ax8mH46g7sgn
	 KCxao9i97bq6RdWnnQKFrUTF2dR89gtoK9eO+hNEJR+hcSvIDyqFih9D6Q6t82tm3D
	 8exfE27vP6P5MzduWxQywQ2VZDvuKHlY3Ep33LmwgCiIIop7n2/xpNHrlidq5zNAKu
	 064j4H/6swojoC3h5mAWaEiSWwd+uBZFcviagog028pX8PcQHPhFVAU7fxHfafLspm
	 K48PJE1EKkWMQ==
Date: Tue, 22 Dec 2026 15:44:46 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: haoruiqiang@kaihong.com, edumazet@kernel.org, ncardwell@google.com,
 netdev@vger.kernel.org, kuniyu@google.com, davem@davemloft.net,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, t.fuechsel@gmx.de,
 lukas.prause@ikt.uni-hannover.de
Subject: Re: [PATCH] tcp: roccet: skip the control path until ->init() has
 run
Message-ID: <20261222154446.0a3c8607@kernel.org>
In-Reply-To: <179754025334.3147.16691613796183207808@kernel.org>
References: <20261215054147.3563120-1-haoruiqiang@kaihong.com>
	<179754025334.3147.16691613796183207808@kernel.org>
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

On Thu, 17 Dec 2026 20:44:13 +0000 netdev-bot+sashiko@kernel.org wrote:
> - [Medium] In net/ipv4/tcp_roccet.c, roccet_control() now returns early
>   when icsk_ca_initialized is 0.

Please either update the commit message or the code to address this
feedback
-- 
pw-bot: cr
