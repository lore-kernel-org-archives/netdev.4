Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126875;
	b=baQ+280qs6PwTz3jYuvg15qAJgqjwurZtyh/At2PRbk7CV07Jqhfd+YG3GHiGp3Zx3fh
	 HWZomByus20ZO5emUm7B5DKwWc8OL79ITpse/Q+gmNVHV42HZddMNscft/NPE/DgD1vbk
	 Ln5OL1s1QIAY4olIvMNXZ+TLlBb3BTFEytCDgvlaVspDkDuBpU08Fxiu4wD82DigH3hgl
	 R9UtfamxCScmUJ5Ah1DudR+Abd+ALceXIzXJg56cjyJ2XI6swQfMcTNHI+YEmUp1WeHbp
	 +9tzdd++8HM9a69Ji2IJQSmi1QHZMfe/9hChizFNVyE1JPOT8IvmDE9WTnoV60Cx10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
	b=IvXwEBmtzlksQdVzMBSCtZ48b/UkQb0CwaTUppAgsKBsWVzDPGN4K+f0KiFw5Y/wNpvw
	 3q2A0taUNkOiL147NB19w6wHdOAXcUT8EkJTgXoqx2CMCH/aWRQuy+AKmlABO8ELVZX6Y
	 m2kbYWdpNb1HxlBKOb7RdmkRmLQq0EFtcMY0YUti9fe30Wqq3PCdp0VQk4bzGKe7B63QT
	 FcOrKI8yG30xfXtujY5ZJWUJSlqpSXVOKjxH9kUQf1PvAMLCi/vWHASlXMSTe3sLmc+r1
	 AMSy4oVvIFzjhOwDWusiCqWAUfho2/qDYobyHOACkfYm8jbGRQIeANX76G7u0fHZhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB4F606A685
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB4F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso1020697a91.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126874; x=1797731674; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=ahU6SkyX9MEMVveRSa0JZ34N5z7yPN5rnTTEJEnY0Mwv/CdEtOPJx3HHuHTt/PkBs9
         isrPFPdD9YHLrqYmzcS6/nwPjxhmaLq+3pVOZlXv0jiNduw7EeOXKuFwoaRD1K008Frf
         rtYG4ftn41Xwfw1VI0LuTzJrdroXXMpB2gZwjsbdb+a5bG3fxGf8YaR3xpxfzZQGHfaJ
         PiEdlIBbAP6G3nHQPjiXQhTGZYaJMRj6jygAOFf/Yrzh4c1b0zkELCdANQ6iync1tAxh
         8J0xWHtdn4XDMcMf0sr006eiO4i3EOKHPoOKYHnIQI33Ie7AGgg4fWon3b7XNrS+rWwD
         zbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126874; x=1797731674;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=BgfJ3QgPDq7pq6+EvCK1y+qrghoROug8K95O6a6dsiMnReD3Eh+eM8bk9m2/crH+BS
         LeBO7Hha1LN2cawfVbBdJ4U2gY4gJIqqVvHy/2JW6EJS/WYsBh8VsJ0SF2jAUmDV3i4A
         YHBut2HthBFy7zLJyuTTGpXwEcwSvEQMgA2j31H9Dz/XYoVPoCiLlqUNNPWIVLXTkq7H
         c3EEwZbkkQiZuMZcMSlbCvd5lM6nphuLJqLtZPGcCoQIzBonyUNQ6pM9A+DubSQAp459
         Cep5DnXiEAxLtVbGty2Y6XYIA2wvJDrely2RXNd2s2/jvKZAj1z+dgvRuSQGMW74Q8c+
         Qetg==
X-Forwarded-Encrypted: i=1; AL+hErEa1ByYMf2Bijq7kVAK7cE3BuTdiZmavMObsb+Xo53y2pjwA9lUIexJXNtyIyhW9dvsUg0Or2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrpbjy2+e0a4vTZgLNeoUgPVWE6QcJfNgM7MN3Hu+gIHMv4N9A
	HHOakq77ogrIoTiAjIunojrJeiWM6juyLwyFnk7qHOJl6OvGR3yr3nEN
X-Gm-Gg: AZFdTZcbzhhQWNXFK93OaCqi1jadzV4NPdJTc2uAuTwoKuM3ctIn/86ptPfZjPzfTWm
	MAreWtNDNSMACMxbFat870jhoY8FrnCN6QlJtOeOXpK7b8UJQNE81jrB0qPVbF3ua6fBLfkyFGU
	iH+r+XZdqMaHEB37LHxdBpxe+NKs0+PqoFfhlUPcPP0tz0DGxtrqc71zwsdN7zkopTPJsc2Q1Ah
	Crrr3LOcQC0vVZoLAohAvC/C7QlYYcd4yQ2Fefvxpct2lnz2ZJkxG8U4M1KowHilmu2Fsj90fH7
	DtskzlRSAXcg0Uj+YPr6Iu2w1p1TW5Dz4BduQVzIE4hEkvjX/01M1U0Ix+2HtQtQAJh/qJbesBN
	jacoc0hzREXwgFML8SvmFKejMeKA9QDHKdONgos+ZSBcS2fvYw7F594MPwoM/uwqXTO/mOv9rzw
	/NK83miNVR+hoCdXgm4BbjA3k4whRN9coVieK1wGhCICB9pVsT+Df0Lbj76+AEB8+ZQzvQcGnkj
	mTDBEjiKk8Vuw8Kezw4/Mn3J2FkL47e3MiQZG4qRpGFge1+42j0xH0vh+aqI1Abgv0z74Zh9sfo
	4MBpqoRDhaaB8EgcHI0xkjk2iAC/9HjMr6HmqYha2wL8S0A+KPPzC7umjUYNg3bw14G0bgSTSX1
	6WGMqRqnaxZS2QKpcbhEVgP33GgozsnhR1A==
X-Received: by 2002:a17:90b:3f10:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b8e9d2c08emr1854160a91.2.1797126874104;
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm9833947a91.7.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 01:54:33 +0000
Message-Id: <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 08:45 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Which is an interesting area to explore. Are you trading one set of
> bugs for another, or are there less bugs overall? From the users
> perspective, the kernel cancelling a bpf_nic op is a bug, even if it
> does not cause a crash. The MAC stops working.

MAC stops working _for_a_second_, the hosts stays up and TCP conncetions
surive. That's a big difference.
If the bug fires after every restart then yeah,
the MAC is down until a fixed driver is loaded.
A driver in bpf_nic doesn't mean that you can be sloppy in writing drivers.
It prevents attacks on the drivers that developers didn't think about.

> You will need a fuller coverage of the API calls in the MAC driver
> before you can answer that, one that allows you to reconfigure the
> rings, change the MTU, etc, which then gets you into the territory
> where you can see an ENOMEM and need to do a role back.

MTU change is already there. It doesn't reallocate anything,
since rx buffers fit max_mtu.

Ring resize is not in this series to make things minimal as I explained
in the previous email, but since you brought up it again...
I found an example to what I was saying earlier: "It's hard to test"....
i40e allocates the new rings first, as netdev driver philosophy demands...
year for nine years its ENOMEM rollback could free the live tx rings and
panic the kernel. 
Commit 4957f668681a fixed that last month.
And i40e as bpf_nic would have prevented the crash. See?

