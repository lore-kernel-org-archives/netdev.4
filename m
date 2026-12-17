Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543347;
	b=IpXHXRbPIw83rnb0igL9GCwIQsBSa4UoL1TCV4TP4IQNhKUjh5u1ZaKOl/NNgITbdpxW
	 kZ9EFBJBGFkbzfYluskH17N/Zlv4htqKScu+Q1h7tCxS/UrMDufF1N7EqRarptcy1DwTi
	 WlMjsdqrWVvhOhbuYnbswr31bYjRXwuLpo7a91hfNwVT0cl/z5Ha9M7ECusSorbK5dyd6
	 9S45n2mODwh7YEyiShv7fpVOeYJoer1XrruDDV22oJOkuyL3hQIetd5xkgYRX9bJRKzE0
	 a9+b6HpHKLFgqyAMdsamQ7EEju5akbtNN0Js5m/MKG6+gCayrivgLldpbESr4O4E7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3jzJM3b80QxbNyT1+nPySAYNz2rV/78eE1nfwiZM+1w=;
	b=jcZVZDZJQpNzyAPqREnpf2A6p4bUpHRR2yujf5bcu/OyUBLln8I1Xi4XB/pwGytrX/IX
	 ccVDuF07YCFTee4IrJPkFy+i6Y8FY3hf/NxfmDQICpdZ2SV8mjRwDUHB7Cbdf66gzVpkG
	 kuZNEac7yr3PSA4UGAtlSLqIWpMh7Iq+QlHYX8CfVRUEsFnw3y0LivxgVJPziVxQ4Cr1M
	 WHrWhLE9nGDBCDzzLmy/hVGCcTBVBiELLTXv+Cj3lXeqtq8iVOFOoZzgRP6TdvySojH9k
	 0lTvbA2HFo8e02x+2yl+jX0hwl72+yE2Wa31sk2jkvVqLfrZ/aH4l/58a4mGbY9YVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=YUlwXJIW;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0610606A68E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0610606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=YUlwXJIW
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8Y-00AbH1-4O; Thu, 17 Dec 2026 22:35:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=3jzJM3b80QxbNyT1+nPySAYNz2rV/78eE1nfwiZM+1w=; b=YUlwXJIWSVIy7ARCWIT/HinR2N
	zsfGs2jM/C9IMJ6XnJQO5p1de7EVBT9sUFux/v5xHSXfaWcy4vX1Mdc7spTSNOm4KY5lQP7Jp/pTw
	0fsxeigYx4dZ7WEqj42V7daqQW0hkQHfqgyi3i7UkIjJnn4aC92U2Lhk3yab4QhroNDjWkpSnDRI6
	aRj6vyYR6iVuTQGdJM3Ap/kEzOpLGr2VvdBdIP+KjlwmkGuQ3CY9aYjw98gdeRlkdqbbbBEUrvBn8
	DMVDA7ymFX3a0T65b/4KfrGGJuZMISz5SI9PwOmKRsJVh+XL4p7tZmmk4B1sDr6RpCTirU5dwf9VK
	euCZ7Gng==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8S-0006Fj-Ma; Thu, 17 Dec 2026 22:35:36 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ8N-00DD8I-Ba;
	Thu, 17 Dec 2026 22:35:31 +0100
Message-ID: <2c9b9dd8-76aa-4a09-af9c-644c747b9433@rbox.co>
Date: Thu, 17 Dec 2026 22:35:30 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, mst@redhat.com, shuah@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
 <179743753868.3136.16097254421691873001@kernel.org>
Content-Language: pl-PL, en-GB
From: Michal Luczaj <mhal@rbox.co>
In-Reply-To: <179743753868.3136.16097254421691873001@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 17:12, netdev-bot+sashiko@kernel.org wrote:

> [Severity: Medium]
> Is SOCK_STREAM=1 correct on every architecture this script can run on?
> 
> MIPS has its own socket type values in arch/mips/include/asm/socket.h:

Fair point. Fixed in v2.

