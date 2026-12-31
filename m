Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709736;
	b=njYPSdoCh2Xg0f9fFtiDfRPhMJOQp8eZx2xqFUYFVtT7Mnkz1uF22FAOxrTpzbJT+d68
	 kHTSx8XYUMzNUC7wPz3R6iTxigmdU4jyogVr28jQCUY4IOt/GMIT74YdZUpIHUaMR00EI
	 CfHXaNcJENwWGEsExIfS6XisswTlzFGL2Dg6HcqJSZl/C50OwUsn0nfokgiFRBWpQl90x
	 OzHbQd9m8zkXy+dQuUbp31Ka8iZoiNucK1YVq+7Om2UNAtl013jvWTMeP6LxV27PLBdOJ
	 ipj5+5AiQ3O6cknWNv63KES1rqeq/3qXsjG4OxKT8hQmA6O8DO+wmR2kkHfGabfINSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
	b=STIzQQk/YEcoSAbSUFMIlsl3qYThmjAb/2P6nPm028gbw0399VzSGo47VRKNKIbMCaSy
	 tYm1bJWhSZbIyVmIoZNKr3MKgvPJCYO5ABy0CF69+spNTDzXKyL8aKEUTu6FxbRsFf195
	 EU1uX7C+1XA9R4WnWyCnq7gY87imIJmgUcBP+vbAop5FnNaCAPeVISHFMV8hiuWQM7hkq
	 Dd7IGjq4B1Omgs5DvVsKfBcUqP9tKO++XXVloKpUKctGsWgZEtUTGJLPzqJ43C/ltcvi8
	 ruxda4TpSpQbBP7vfghfujRxFSw357925YiUnNKib8tMSAILP/chdXIoIPChwZDDFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNr2XuGy;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DFE606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DFE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNr2XuGy
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so18612169eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709734; x=1799314534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
        b=DNr2XuGy7YxHT+QX0JMQJCrOqRzKnhhq1R0yAyiBVxAMdvNgSDbYAfTon4eItV3PwC
         J4P2JWEqdVySpwga9HzAgJy3vhTE+ZaZH/HpmG7M+OYGcWa3AF+mT7GMeqDRxZuSIhZM
         73Ls7ZjrDbTNBZ0J1QocHunasYctkRx0XMlXZCNxigwmZXqVV2WL9rRw6NryU4uZ4H79
         MVjoKYZu8InfMviRbsuARuyxdOD45bzIrdhkR56gp2Nz7ii/95bhFJw6yDpB/SAgUdlN
         FsjqI4VQADLT714ORJ3XNezh6PpOAk7Hd2Ir/uxBN+fYpIyjWfYmAMifKYpqOS0goTZM
         8gLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709734; x=1799314534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
        b=QwHBuHIJhTdeO+hzZp1vJvZ8Kq/uJ7d4aZ5Spp+T2m+gl2QWZI3aIOoYVe9LrmFLib
         oc1Q4WqXcT1Zxy9t1nzzX5PW96hC50pA8jXtoiKxsDaDO10DgxTUHADzoxh2GKvkXijO
         G6GWlIV49NA7CePBk19su+dibPSRj18e/eFzB3lZtwNRLTZYrpXJnLE/6tEULWe96+N5
         23kCeIg4j53aKH30BKvm+xlB6zOVKwQb7brcPTRC1cTeeDnKq9W0IGipVRGvgDMppsux
         0mheLFHLCFwCG6OH1x3ofoTQymZxRm3kJlihtHScCDdVd82vmX5txAiJ7DrX97TtSRYc
         uv3Q==
X-Forwarded-Encrypted: i=1; AL+hErEthoB6VRhPWGNiidOhE8C27rzBT1jvImtP5ArWze31udgHP4jioV68H6MM5j5EBbjKSUDz9+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz8qEO4sS7XSG6Salp1Vj9iNUzYG29TbIlVFkr7GgbxzrHBswo
	wBxJmTbiGeE4CWu8EjmW0knUtwflwZUOmSLJ/T6m3BpfR2DDQIKHzsOE
X-Gm-Gg: AZFdTZedx4Kg4eR7CxU9mH5PcG0fyR+PnHAn6nU1oXxJ5aWDKnnYYfH5W8Ted8Jcyx5
	V0ymNIzQS/mDVjdwQMNQq0TOEd6S/aWO5vieTdFM1GGTMCZw6wVwylG9PrT/hnbK1nDjUrFudOh
	JRS51yb+FPNtabPTFQlO+ZmsoHDFh+QIeo8GEuIJQSbh/cDx272XHO5oUXkPxgzTeSQkmlSxJqo
	bRSCJv8uP8WKtvVcxNNbnE0PrGzeSD3jUlWVSXZAXbfd7PLoPkhB5h0sXfyunGfRhDvjZeyyNz4
	pFzhvKSjjDm6R2hg/f7ez/KIng51i+xKvwuuo8+e/eAb2lonnO0LPLKg04hYGwPGpVWuSFXXP83
	ATwjIZ4hiaIcJTiQ1wiYA/a0YRTobI6G/3WUH4rHXrEtgAgw+FJf/IGt2bEkgjQyGxdd6c02Qam
	js3kTpA6okvTHuWpsmw3BL7CAIIOW7h6AJTd/B3gnzFnXFkAz3XPjZ9bTdz2U/bN3niy5Z9tJm4
	hdJkFFRSxbUUraP9i1B3iD1Q8RAGS6rBfEtpZS1KbdnU0yXeBsXSCCy5+rUy3XbFQcYZcgDyR+F
	z+J3xVgn4bsg9RXbSg/6VWFm5Es6JD6nESCfZHkZx1DQdu94B0EibZfjNybg6Bmn
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr45379209eec.8.1798709734380;
        Thu, 31 Dec 2026 01:35:34 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm56055400eec.21.2026.12.31.01.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:34 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sbfmt06@gmail.com
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Thu, 31 Dec 2026 09:35:24 +0000
Message-ID: <20261231093524.198775-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229015145.221-3-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com> <20261229015145.221-3-sbfmt06@gmail.com>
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

Hi Minjun,

Tested together with 1/2, on net (32e1a4804), arm64 under QEMU with
KASAN and PROVE_LOCKING. One large UDP datagram through a vrf with
netem (500ms), socket closed right after sendto():

                   before                              after
  IPv4   refcount underflow, then inet_sock_destruct    clean
         warnings and a suspicious-RCU-usage report
  IPv6   same pattern                                   clean

Controls (no netem; netem with a 9000 MTU, so no fragmentation) stayed
clean on all kernels. As far as I can tell this datagram already has a
frag_list from the UDP send, so it goes through ip_do_fragment()'s fast
path rather than reassembly; that's why 1/2 alone leaves this case
unchanged.

On the bot's low-priority concern about the 6.18 backport: I checked
both. In 6.18.71, __sock_wfree() and tcp_wfree() are not exported, and
CONFIG_IPV6 is still tristate, so building ipv6.ko there with this
backport applied as-is would fail to resolve those symbols. In the
current net tree both are EXPORT_SYMBOL_GPL, and separately CONFIG_IPV6
has become bool, not tristate, so mainline is unaffected for a second,
independent reason the bot didn't mention. A 6.18 backport would need
the exports added too.

Unrelated to this series: the same reviewer raised a pre-existing,
unreproduced concern about ihl handling in vrf_process_v4_outbound(). I
built a direct test for it (an oversized AF_PACKET SOCK_RAW frame with
ihl=15 through a vrf with a small-MTU egress) on this same base kernel.
Fragmentation did happen, but the four fragments I captured all had
their header bytes intact, matching what I sent; I did not reproduce a
leak. Mentioning only as a closed-out FYI, not asking for anything here.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
