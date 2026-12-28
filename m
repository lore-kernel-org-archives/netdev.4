Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471333;
	b=FH2c+TPb7W9Myzy8/rWXeFZROCcRW6EUQSUc+bqk9RVzbLT9EH7Dfe19lG4dmXkmqniV
	 KhsDPfIluHYKyKZ3VvvVDe5m9JK58D2V5WjhhpzZuzfxNpI0fqK5ZmYdhunuYgMJ4LILU
	 4Gmj3zoeBuyDlvFTVGEQMa0mcH5mVSI5u2jeCUoyiccd5HPk8+l8FS2Eao4/CdiUzjr25
	 G9KLxs+eeQSdWPdn4SXv25x+fPSGdbF69VmM6mk+HRtJvIjhDhdAL8pTDzOfLTVWQqaGo
	 EFFR2Vi/pWQJeslDH/xF6RN4mjnEh8/W7eLHe5jDtxfI81xmmf08FM+qN9WvmMAm69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
	b=L5EB2XyQXarcwha4l9HCYyB4Ivx/+jpEOS76FgYJ5UWaEQmjkIZUxeiVQVvpHiFfOpkA
	 wBpuNmI7Y0v2wf/pMSQDlf7p2TxaV4UqVgIBkD8g7+sJAGAz4+03D4eT4tShDlHf6Zi55
	 19pf76IciYSV7XnJJC/pVI567sUkUQae8sOyVZF2rwCgxvLtZfOFg1Xx0PKbKoArTepL1
	 S2MrZJXPtT8k6r580jKDwLQ2sL/8QZg9jc88Ve28gFKonHI/UZFqLKlKsDggCvEVUulsy
	 x2uWoxJAHPjqOxWGvISBgNK1STDqW+DOibpl42JMC49d4XKe1Er0kH3ANkuZ/Wvtufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jKsd/p/r";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A9F606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A9F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKsd/p/r
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so3267246a91.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471332; x=1799076132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=jKsd/p/r0okZ3AdmHTPI7ZQbQa171P7FEy3ysalbzRcO0y2kShMP4J3ek8X3mhNSYs
         F8OUpcOgLDi+B0BfSfCfjwzqgpUNJu5yGgPwGjTDVVrsnfka3K0p/Vpn2w+axx64yuFz
         1nO4k/HpjjP2IZQX4sqP0o53cwg1iuckwxugm5N+W0edrQmJsG44PWgQiGtym5fqjKGw
         Dr61YbU0WUUP8lCsHehvW0W225v6jf9knXQJf7oLgwIIhIN3ajLV6ztkpewKO/9/CDsw
         BG8hrmZjXifDAsyJrZbU7pNa69plP4E557jmfO5y8yUw17U6BHzRbfW9Gyi5nZkVy2oJ
         RmPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471332; x=1799076132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=Luv1n+2ORyppcvzP7M5uxXF8EIRIsbWMwx4AcUnv2L5tZQwcwRyKEHfC6cywAUiFGH
         wAWXyTWn2roSYgsmEfo4aBsM+g+72pmpbNMpqOMaIJd/I1uwznOsVKd8s6DRBmpjlDRy
         ewdzJ/Q2SLUoKvEAnKqa7Eh1G2BTS4b3tmp9lBGIUkad01GzOZhE4YSjjVPMfZe6mpYR
         9GyiXivyOEziGGqX0vmiFly+o5uutt5zjDuuqpt+zXEHPTS6RbAW0ZHTfLSXezANB6BE
         hoe85yGPRTlDu6pJoBOfxQXLoBngcm0E7ECgQBjn60v2G7EmkwMbGYYk4azXewXOtAGD
         H+Og==
X-Forwarded-Encrypted: i=1; AL+hErF3F+3m9WdtCJ7qnDCb+0KNZ9Z5pYYfkVIi0Z1nkD8ajLf01NOV6gWQY052FF1GWKWKijLlwfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOL7oVB1Obp+Sj5QnaKQgWQ7Se+DaL4o4EIrYRkg6sLOVlaenh
	xyVzY9UtHArywiap9ujhzBGPaJBCXVkXs2jSdy5L2wD0TWTDF+2r0kPj
X-Gm-Gg: AZFdTZf6Ci5p/hq51aNiBxMh2qSiWYvLt7DKpOAS5SW8lUbpg50bklC/XhcxU47PcGA
	ZBtoe6LOlyCB1PKhPGGaUH/HLWN7uVCnD4L8YU9mZegLGatRrttCf5TmvJPCxNYXSL8CGsEv/r2
	YCQVmuqb4wocuwrvNDPJt2OIdUPO868hMjUzF3Q+a5j5QtZBJOlHfPhuysL5dcf2YG4aYo3vsJb
	bW3WVWKI4yM/7Q/dukE3AAKnV4tlRs9GvzxWOHT//0tPzxxg0O5MpzmPZ/iiKizxjw6WxIYNqiA
	hkqX0+tqvupGGoo6kAvwNEP+Fly6lIjeKjB5gotY+CzaDbqL3d0Hw7stfjg4/+6/RJxh2mgMQXF
	nRxGkjyUK+4bT1+r6s9rqTt/Ygllg/qY5JYWbCXs7jceCa+T0mfDF0mP6JwWkXAnStB3r2w0j0l
	SF661WMcfNaYgtiUN7C7w2/pOpt9JPtlrThzQqWnlgyhNJ8Jw/hW8uJ7TxEXFjdKhgsxmLVNwlH
	KeJ2AMWN2oDTJZaZ8BTf0Oj4uT7Zg45zaueTMBGvOy1vsQgXYPjPd+BeSSWqEEVZpZaitZpjSW7
	4g3s1OivVq+UK0QUiqoohiDpRQkkUUPP790W7r4WWYdkqdRmZiwYp96Vj49q5Wtq
X-Received: by 2002:a17:90a:1c0f:b0:3bc:54f7:44c4 with SMTP id 98e67ed59e1d1-3bc54f746a6mr4315583a91.55.1798471332475;
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm24309856a91.2.2026.12.28.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Tue, 29 Dec 2026 00:21:57 +0900
Message-ID: <20261228152157.1672-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
References: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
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

On 12/28/26 Nikolay Aleksandrov wrote:
> I'd fix this in a more central place for everyone instead of sprinkling
> these checks all over.

Agreed. I tried three places on net main, with the reproducers for the
bridge and for bond_handle_frame(), which has the same problem. All three
fix both:

1. act_mirred drops a packet without an Ethernet header instead of passing
   it to the ingress of an Ethernet device, like bpf_redirect() does. But
   redirecting from an L3 tunnel to the ingress of, for example, a dummy
   device works today if the packet just goes to the IP stack. This breaks
   it.

2. __netif_receive_skb_core() drops it before calling the rx_handler of an
   Ethernet device. The setup above still works, but not when the dummy
   device has a macvlan on top. And the check is in the receive path of
   everyone.

3. act_mirred adds an empty Ethernet header (zero addresses and
   skb->protocol) in this case. Both setups keep working, and the bridge
   drops the packet because of the zero source address.

I would send 3 as a patch for act_mirred, in place of this one, and remove
the bond_handle_frame() part from my bonding patch. If you or Jamal prefer
1 or 2, I can send that instead.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
