Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.220.120.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433125;
	b=b5I5vls+vz+Qz8AQrV2gCEEly1jkH8Si3El8rHoyrMJhf9zwG+afFHeTC161V2vwekSQ
	 SEJ1OsUac1pIyu3N56yWSZNCDbXTCsw01xLd6Z6MpLjdaNVO044R5ZVE6B4k4VSepjET8
	 eZdhefPsUI7TiAVKIODndssgeBJHaRovcvgNCifYsXs2mnRHwxeK8u6ImzM9ywkSeL2+f
	 yU2qUqlPomz4C49bDdIaoodNZ6kp9DZVTBlTmY9PEAy0ucZRIneFxvca6nXT+SGsDm23Y
	 gpUhMOW47j/w9tws0Tf1sIlOdg4AwU2H6167eT1Ow02Me4CdhA7mvzwho3bS/xuEJ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433125;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iDLyx5U24bElOBMe0AqsgOX/iMCeXHda2tCyB8ue9U0=;
	b=RsoVrpkVbMFegOr1gNMPb2zU41PJYwX04umKT0aBGDmOwA3E+wCO+hkoBYk5nuPpfoAf
	 uPJJ2PKcB1dORBxZQJ8o1E9IlwWlcVLmc6B8+yPAW0ukG6urCzrPzAZEkXUew/Y1EmQaU
	 RHoPcE2CLffYyd2H5W6kZC/8Vp2fnXS4qY4IOJK5i9l+ofi+z5G8fJyN4hUe6tdTQVHMX
	 iF6CB3TH1NvDAvlLEQc8IdRbF5oIYZmvLGl4ZCEeec79r7KAQ9zj3oUCSNaqvTzI+V0cr
	 x9IaN9rT07XDtPFeBw68DVIM2cuawE1jtYTuoKdt0TXjbtrvhCH2POXLKxU3uwOgbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grapheneos.org;
	spf=pass smtp.mailfrom=grapheneos.org;
	dkim=pass header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b="h1/LGEz5";
	arc=none smtp.remote-ip=206.220.120.4
Received: from mail.grapheneos.org (mail.grapheneos.org [206.220.120.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B21606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=h1/LGEz5
Received: by mail.grapheneos.org (Postfix) id 37C0F3C08EF3B;
	Sat, 05 Dec 2026 01:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=grapheneos.org;
	s=default; t=1796433117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iDLyx5U24bElOBMe0AqsgOX/iMCeXHda2tCyB8ue9U0=;
	b=h1/LGEz5cqlanj4809qmvxni+uZF2BJB5CUZ5LwnVK9JNvpD09/7oE3D6hH04ljo4Xf3np
	Okxy3fhRP672oKEQXe6v8R6Mf9afEkpQBJzqvF629hp79gPfwRuEwaw2t2ytC8heK1qwNm
	jW2b9BtHJdBEtCt/uhbkIFhxRh+lUdXubkemx+m3XbGlyDxKq/YgJfeDOllKt+aKJ2v/z1
	xHh2cAotbgU6ahsjWlcC/RjAe+SgFfLMtoFFHaKpUny3KfaBwwjWiAs7opcyDi3yE7Is92
	U5i5bqW3MLN6DPQJrru32s7QavC5iRu0L5HiMMwHNR0Nas4wQNoH8wwpufW4Hw==
Message-ID: <ea50567c-00a4-4062-8a74-637b7b089600@grapheneos.org>
Date: Sat, 5 Dec 2026 01:11:48 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [RFC net-next] ipv4: route lookup shortcuts bypass FIB
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com
References: <20261203005235.52847-1-liamsmith827@grapheneos.org>
Content-Language: en-US
From: liamsmith827 <liamsmith827@grapheneos.org>
In-Reply-To: <20261203005235.52847-1-liamsmith827@grapheneos.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 00:52, liamsmith827@grapheneos.org wrote:
> B. Since we intend to manage the routes ourselves, a simpler approach
>     is to always call fib_lookup() in ip_route_output_key_hash_rcu(),
>     but leave the routes entirely to userspace. This would break
>     existing setups, so it would need a configuration parameter,
>     although the implementation is much simpler than A.
>   
> We'd appreciate your input on these approaches, and on whether either is
> likely to be accepted.

I've implemented B as it's a small, noninvasive patch. Best wait for me 
to submit that before providing the requested input.

