Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324851;
	b=PPEUENU9WEfDLPxpat/ZjiexmsPLIRAefAOUyTOsfU4z4OlsBomRacGZ8dxViZYxkIx4
	 wS0m9rMNzcBK55haI8Me1cfyrGUU9mLIQe9BM4lLpwnGAuU9uPmxDdOmWjdqCDXcPDMFM
	 1hZcuPqGOgQsUut1w/tFYjNE8mpQh+DkpNBXMILjt8hGK11tQdlbstC0R4sP2/Tj7oGb5
	 n9kgnGMXXm/9Kh+IB9d7DO9a+R0XJ+SqiOnT3M272chGKY4p2eHrhEx77TfdnbEM8655B
	 Fqc3gnMQBMphn0DrW1sDA7Rj0VDgkSqx7gt2/tVQlJZDbJHdgn4K00Pl5Lo/GO2AIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324851;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=LrAhdYg9a8ujuCGhKMWevMQTZZ9yoput3ZjMpPl5q1k+7WwoSNJNFkbjDM3FoeSx/UpC
	 1BxGxbwTooIx9rmt5N/zLHrXVy3BMZrp/ug5xL8I/wI0B45uADiwJbSi55aguMhLI+959
	 DpBJcklepktX1fufr/3XnCIXIaIHz+k23DIKEaGR3zpGJF7p1RKC725RuUs7hJhYyWQm5
	 BD7Xxofu37UYWq4GrFvAvnu9v2XGjFwsXZbqTxqtCC2vdAPdamgDFF3PzFrDrEWZ1G5lT
	 uEMbYQwEpOP6Kg7326IgUCY+YiB2ZHlRjtKbnR2PqNspznh415jhPxWECz4TufONyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZQekFTR7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BohoJ4Q0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C116606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C116606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZQekFTR7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BohoJ4Q0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797324850;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
	b=ZQekFTR7k0YZwQ3a8CHeI/Dv1aIZVixUctWwZuK7JlWd4MiYVq5I2OLXc0lCZNAX86dyk4
	aGG7ZlHYEckpYoC1/YV25S5NWjHxhdMoP+I6T8CQM0Li8/FvwrB+2k1TXxAQkw3jiNaHBI
	A6ezUx5Do0yuCeAC+7pVR+DUHp/P/fs=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-122-1jQAy7s0Ou2PnVfJ-X0Bwg-1; Tue, 15 Dec 2026 08:54:02 +0000
X-MC-Unique: 1jQAy7s0Ou2PnVfJ-X0Bwg-1
X-Mimecast-MFC-AGG-ID: 1jQAy7s0Ou2PnVfJ-X0Bwg_1797324839
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4deca7972c7so418826f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797324838; x=1797929638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=BohoJ4Q0q4ZfPKSbODMpV50DJdYMc4msWMsZ5VXtB5K+zRGdldFBBBKHu7tpQVj6or
         j8D3FvYcrUo3ZhUI5fYElLLL14H/RYPYUeo8uUcmir3uUABGuN3dl6nXYvAVmIFe/xnp
         awNGKQcRhD8Jlvo5EAKtdRgCBktNSJdD6WaSYmx0Tr82g02Ti9XID8Oh6pSQLxLAeQGU
         o7/pM8jIdgXK1WJ23byNJovHq5ojalMrwvb6aRZSCq/oCV/sym6UNZChX9LsnW0Os7Uh
         LQrAGhPhMJcYJZ54nf5bWM22wQj/REKvNGxzn09a3oUK7JbmJP6a3u32xYnskBfVMbJW
         urpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324838; x=1797929638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bc06Wt2GmUe7sOpzpW1J3iQaaQtiSKpsyb8TsZKkfE=;
        b=lsBpNfd1u3tyv6ewDLoxvd0xaBoAdBJmQ2YcG4mayMT1QKgeSsli6pO/5tm7s1wc0T
         HVkOdKp6ZYmPmQG9DoummDw8Y5ADWlhH2qB5/vISue7GTad9h9MiayZDOJsvb6VW8SNu
         V1AE21i1nMt1xbRu5bbx5dX+c8cTZjgLfZDns3e8DpUkF44WMfkPWO2YAoPIh7Sm7cY4
         L4Nvc9/to9equqHw6BF4X4micthg4+sEGNWP16LfUfh169LIn23KTV0ODguEv8vfvcmy
         AVC2TNqCi17fagMwqrItfxRDaNDJgnI8BCwlK2AriFRyZoAKVZtvAKOHN5094LGBaFEa
         2Mbw==
X-Forwarded-Encrypted: i=1; AL+hErFcxtCJgLHcKT6WKEXCqQmAnChEt2Ugmf6ZevuNPHon6xMahDkOZD5w+lHmQ/9lSOBhrgrRNCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hYlLaQUfwl8Bdc/7334rET6OXI2kBkVSh6ylmw71r67d2BFF9
	8LUYpg/qr0Fv1MP8bfGSHq/k+pmUx8hC6OQdBeuu0m83U6Ulpe60Ha3iWw+G0xwUo87nhsYTuIs
	64GSL4jeSnX590Dj942Gu9H9s8Dhk4p5baGL4RLMiXfWeYS8o5S6WkEjSsg==
X-Gm-Gg: AZFdTZdvMsgj/ABQGxuG169t6H+UPIqLDJBDYR9o6sk/wt9kKPhujpkJahbngAJc5YB
	sLdnGef/yQv3CTmpXt9MzCMrQ15geGX2RNNsy1xtSg0V7pyHGBaGhonSWouMJs3ujsRfnpsrAcy
	3HRBUXfrkqfbfUij+CNEGSOP6L3fW27EmLMPW0dh47W0Pd+Wvy8Zof3GCmZKir7JZbT3i0yA/ZF
	aADLRNS0R0D/k33fJTkVndcENWCJd0XOrIHDVsBikOb/zm648Z5p59DZk+Gjpnm8pnW1yrt65Rj
	Xu0OUJYobpfGzq0qz4mYUqsdppzsJa0vAwSFGuuSHIAKfpsXHAiAZ/49qvgDYFeJzKmjdGDo0s5
	MIrX/qj0cW8QQZ8L/3k7X+Ip4iQQfQ9CE9zkvOlSHo2BCdTVzanHi0rSGz2OrA9frVfoCUTu21W
	SafvdLLUxnPPFtA4VvVpB+baizHvFeDEuBiK+I7+6tRoN0Kj2ieQQ7OLU=
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22582035e9.10.1797324838575;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
X-Received: by 2002:a05:600c:8b63:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bd8c1cea63mr22581545e9.10.1797324838184;
        Tue, 15 Dec 2026 00:53:58 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm318036585e9.5.2026.12.15.00.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:53:57 -0800 (PST)
Message-ID: <e23e0354-2297-4cee-958d-cbdf751c05a1@redhat.com>
Date: Tue, 15 Dec 2026 09:53:56 +0100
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261210192746.3190572-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 20:27, Björn Töpel wrote:
> An XDP program that frees frags of a multi-buffer packet, with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
> packet or passes it without frags, makes mlx5 drain one page reference
> too many. This is a sibling of the bug that Dragos fixed for transmit,
> redirect and pass with frags left, in
> 
>    commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag counting for striding RQ")
>    commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag counting for legacy RQ")
> 
> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
> legacy RQ.
> 
> On the legacy RQ the warning comes from NAPI, once per packet. On a
> host with a serial console, a burst of them stalled RCU into a panic.
> 
> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
> program per case, on both RQ types.
Since both patches here address issues present since day 1, are entirely
sashiko driven, do not look critical, we are very late in the cycle, I'll
move this one to net-next.

/P
