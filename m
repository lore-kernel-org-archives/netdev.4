Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213859;
	b=eCwZdfchzwe9qynmL14ITrOmp7D10eUaBwADhAMLcpCppEGZCxkSerS82mvSonsfyrdN
	 LV2x3HW5hHFanxz5Y0Wx6uZdw4wyQD53RJnMIuIwAVo4kiJKBGsPUZj+lCaNK7BYG8Aor
	 g+ZOYVITNllvslYmP0FhkmM3LoEwaKkyCHYIrqAIWs9ycQJcgwHnPA9mUX6EcLo0eC5br
	 hRgg73amFN7Tr2Rq9/u0MC5+nbyg70lCkzL0vhWxMKq8IW+UsC97l83PZgiqRiEfEt8i5
	 b+0boYOdhBNsB9yZAVvHrUks1NqpoYpPb4GnmrLWsVJsnKqd2D04mf/4YrQK2gYUpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
	b=cw+COfRSq5htnBv+Ws7RtJGvncHXhx9qi2ZUsWynLFwxy8CrA6JdCErO2FzfG7wRc7xh
	 bwjlsZg3E7FOwr2BoxeS0G5FgaQTJTM3Ng//5s2PvSGYKlH6Srab4h0fMa8PYBhUMV/hI
	 qB5eG8A2ALErypT6N7m4cObWfm6Ce0f3cAyKBoVq4CQY9ZwlKDXINmAxFxvC38ij6+XOM
	 FSgMIeIdlSg6WsPMMJe3YoEdKuZBtP8n7cwP5Q3ugkbBdQfhKoGPNZiF9GNTHuozH+n28
	 HrcysEhkZ0QCDYV7rpry+6YAQbonHnDLjSDFYFjX5IMaBPGzHc52ZorHKGu4g1dIhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iKsaDEs9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hl3kshjO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43BF606A33C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43BF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iKsaDEs9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hl3kshjO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796213856;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
	b=iKsaDEs9xZUThpSXTZ4pAsPAsCuJ+QXNzyeeSBmVLP3J3ku9b9lIHmX9D/dwMMZZZgN6rQ
	BZVtWPWniHx5rDg1CSqzFuBUSLZi5iQxmgaS/qZnLQrHkDuZqReiWfm8wJTttvnBBybe7Y
	W7qR2O4U2+e1qqyPMvi976vPmlhojvo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-573-Iun9nG3LNMG9IpbgZnju8Q-1; Wed, 2 Dec 2026 12:17:34 +0000
X-MC-Unique: Iun9nG3LNMG9IpbgZnju8Q-1
X-Mimecast-MFC-AGG-ID: Iun9nG3LNMG9IpbgZnju8Q_1796213854
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo7774918f8f.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 04:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796213854; x=1796818654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
        b=hl3kshjOZJVoPLG4TJnhmar2x7XKHStdKa4WbWBYO9pWyd4wxZ6e033loCOfqdz+9R
         uM+J44s066Y9KHjTZJz5CH/gy8uV6dAIz+Wt2YRkA+G0O1l6nLvJcABku+UpHfZJmt+Z
         Nfsg6ghAvDWYb199jJwc1d+Ag4ErzfTV6juLA+JkUWMfPD0ml4LOeaXaNZ/ZrbsO09ms
         enZLp4KKNwHIykqqjTxeGcQsqA3Gs/Cf4i7Ha1vSDK9MvftepGJpTtYs9Gp/DxBt5e3r
         1N7R2mpYAsRz72CPC+Fin7vx3u3kAPzR8jmaabG0nF5XbzRhAOuXFYolCMZPyNXFv2Z5
         m1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213854; x=1796818654;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
        b=hxJeVnAj2VtPIJHhoISHx+D+KevxqDSQDIeTqwuXyHlYDYiWFzrfAbp4mkaUOpqnMk
         zJcOu4AthPfFqmqgh0uA7hW13z2/PoJ8t+bARkxwvNCNhjpvILla1S26I1Z3iwUFDgWw
         AmL6gNXy72IsJtoVa10fW6cX1b1fQy2pVgeMTBYQ/LnSCj0hb8UGb7H5vT6tXwgTLn09
         Hqs/KsW0Ui977fw5brxXPrbhwXeDwzsAcv4b3piWmxvvnE4NhqNyZt8EILtqEn5aFxX1
         UDV7rhlg093FH5aELGCNMiprcXQ+iJ1zOspczET7mJ3NxyainY0KCTQsfMdB7FbMk6Qj
         NufQ==
X-Forwarded-Encrypted: i=1; AL+hErGc83q82nzsyS9zMWNo+1/lr9184bMAsROfF16aErCJ4XNIo2ltESAxmKagfOt4mL4yeC8UUO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s08UiIG+/UKRuGq1+gZXfzK4BRS0yom88pfyonlHOAsv2/7u3
	2Uj00lw+i0eJhPrWHUX+Vimn2Ml/qP4F1J1M8AyqujovdZYNhYUvr4LBfquv3GSyCrlwYG37DZH
	LwL/BTp1/6AmDvHV7Sxn1LHbsAWRV1AVdv5yAwNAaIdC5dESm8yv5NKc7HQ==
X-Gm-Gg: AZFdTZfe3S+nO+0kdEO5si7WbbGsBIjFcu3PUF/m7vdoyrL6Dbt6/yaelv0FfEwsrzI
	xAOQKS7oS9yshg3f8v0cnS/hS++W55VrUmpMevBiJzfP9syEVLXwt6T5RbrTlHs9/FEvWONQ7II
	tBTA0ZaTVImrIVW6UxrzP6ZEZrCwin0QVMABiSV8UGRIcRotuEQPHi6cyImRw9Nt6w4g6DH27xK
	lmxNzzpemnfwybw4eCzTeGXGAda5oCUlR138uPZukIb9EeZ33WOgCVq3SwbHkhg5eKzHU4vdxq+
	hTuMr6zpU8qFWvTxDcUFdWyYi1XV95oqc27AO/RWdXB/ublb9M1lzyp436XhKwvUEYB+quNRo5r
	JFzl0KPyB2dqjitr4ZG7TfFoLd76nFC6g+HJ3Fz/0vLT4WKETwqomfBA0dQzf1yyCwPQdZoNExf
	0v8DNV/sLDnZR1MkDuQ46moyXlBFdixgLR0g2r0qswZig=
X-Received: by 2002:adf:e183:0:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4abb5cc17dcmr69392972f8f.33.1796213853721;
        Wed, 02 Dec 2026 04:17:33 -0800 (PST)
X-Received: by 2002:adf:e183:0:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4abb5cc17dcmr69392927f8f.33.1796213853294;
        Wed, 02 Dec 2026 04:17:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm79030632f8f.58.2026.12.02.04.17.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:17:32 -0800 (PST)
Message-ID: <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>
Date: Wed, 2 Dec 2026 13:17:31 +0100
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
Subject: Re: [PATCH net] wireguard: peerlookup: avoid redundant peer pointer
 store
To: Zheng Shuhao <viennaoffh@gmail.com>, netdev@vger.kernel.org
Cc: Jason@zx2c4.com, wireguard@lists.zx2c4.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
References: <20261124150517.565-1-viennaoffh@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124150517.565-1-viennaoffh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 16:05, Zheng Shuhao wrote:
> syzbot reported a KCSAN data race between
> wg_index_hashtable_lookup() and wg_packet_decrypt_worker().
> 
> wg_index_hashtable_lookup() obtains a reference to entry->peer, then
> writes the reference back to entry->peer. The peer pointer is set when
> the index entry is initialized; the lookup does not need to modify it.
> Packet workers read this field concurrently, so the redundant store
> triggers the KCSAN report.
> 
> Keep the acquired reference in a local variable and return it through
> the peer output parameter instead.
> 
> Testing:
> - Built x86_64 with CONFIG_KCSAN=y and CONFIG_KCSAN_EARLY_ENABLE=y.
>    CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY and
>    CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC were unset.
> - Ran a 120-second local QEMU stress test with bidirectional UDP traffic
>    over two WireGuard network namespaces. Four iperf3 ports with -P 8
>    generated 32 streams per direction (64 total). The baseline reported
>    39 races involving wg_packet_decrypt_worker and 115 reports involving
>    wg_index_hashtable_lookup overall. The patched kernel reported none
>    involving wg_index_hashtable_lookup. Both runs completed successfully;
>    unrelated KCSAN reports remained in the patched run.
> - The upstream WireGuard QEMU selftest suite was not rerun with this
>    exact KCSAN configuration.
> 
> Reported-by: syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
> Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
> Closes: https://syzkaller.appspot.com/bug?extid=434045ea68296f3f0219
> Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
@Jason: I assume this will go via your tree first, please LMK if you
prefer we take it directly.

FTR, the data race looks harmless, this is net-next material,

/P
