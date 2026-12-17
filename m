Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507758;
	b=oDVlkizaUxGJVZ5W43QPLRa5bCjJouhBtf82aTO3MNSZ/2hVwF2AtqOx7YXwZCMzwpyp
	 NDZvRwdSzVuY3psbGikp2RgY6c1Y7K1cTco77w69uWypsH7CaFeu8ZPPjGnKs0hNE7LIx
	 xPtlXFEk+AEzUE13LdsLwr6/is+1rbh749YBA6/7ppU1DIh4VwYXbnrvHaCD4PZkONfrR
	 5WBwKQuED18w0Sav1HInu1M5MglEsPKhJ0Hx9rnGTUB1U501Qmq+fjmY5D7/BdJ92cv3t
	 KRLsTD4+TnK5gVrkJH6hp1rCw77Go+tg3dHj6ShmtARf0dZJI/UFZkiRFjR8OAPjOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507758;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MYUNcgpQwQtLkPYEg/LxRvG/6lGb7Xwlqyn/KUONa4I=;
	b=dlZFzhhCVYkjkiCwyQrPf8ABbwaM2PlQIr/iw+OPKb1Xpt8MhkluPJjV70et8I7lONyD
	 ozsLxlY0g36/3C5a06rSPz2vpErs0ft2RlwzJkcJXF37R+KfrGEBysU9B2/IZS51cRPFd
	 b3B+x1+8Ks9Pq9KfMncB02IFraD9Q0cAAd6hIBgJZsuKrseBXtLZ6f2cBCwWZV7Led3fr
	 7W9dKpcHjltDv2Cuty9RiABhQV3R7RAEwOh29z+GK5Q1aeGqi7xnF2cizK/44mS6qR1wr
	 4ODv0BFfTrAKl3PfX1rvEETxzociIDIk8QPCP/u49Inhs+oxDuAtzlQcGonnQCFNvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BOcZKCWB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=diWYidzA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7832606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7832606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BOcZKCWB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=diWYidzA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797507756;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MYUNcgpQwQtLkPYEg/LxRvG/6lGb7Xwlqyn/KUONa4I=;
	b=BOcZKCWBGX7x2ZhRzBoFDxJ0AhV/mVJQj92ovO/rSB8wC1+TCFW6Bi/pF10wQvnVL10BE/
	8GePoxx/+rLnOWHKvuwADfKaJY16OepeQuszO/LF7m7DHj41W/KhD3cJG/3+Eg8tQxwakg
	r4VupenCDMSYw/TvmCqP6kJ9MIPluy8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-625-ruNb4MTcNSq8m0t3mHRjeA-1; Thu, 17 Dec 2026 11:42:35 +0000
X-MC-Unique: ruNb4MTcNSq8m0t3mHRjeA-1
X-Mimecast-MFC-AGG-ID: ruNb4MTcNSq8m0t3mHRjeA_1797507754
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso4731455e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797507754; x=1798112554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYUNcgpQwQtLkPYEg/LxRvG/6lGb7Xwlqyn/KUONa4I=;
        b=diWYidzAhiS/G53XOiKL5nF5ck0uOCuy0TSbd0eCOvashGJwITLd6czOP3tqW72twE
         gQAvsWvG75jgqomdrVXpzFz8sdn6thmmrY32Yyjn91kpbbNhbdxZNNWtl2gg2DbXHSSr
         oG3oirfuMyEDPPk40aczfeLXI/Ww+5gY0KblCEAhRHM+tEkeqhOgt23rkF0D6Rf/V2oI
         Gd4pJQJcQd9cioYQ9SLXd3wy8ghIRAhzTNohVt0NXPvmEqQ+wyaJxT7GLYW8UmeESZEX
         n6SgTiCBzCTOMoUzrlBSVBt19Q+kPeOj2PK03T0DmmPtPTNTa074VgdLRUAH++9JE8d+
         RQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507754; x=1798112554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYUNcgpQwQtLkPYEg/LxRvG/6lGb7Xwlqyn/KUONa4I=;
        b=QL03MkI11EEiGEMCq4w9J48SgjbBMEQftf27ibRdBAK6fBS9ZYIeYYHepI2Rq348tC
         kWfKpFzyQsbk7xIMJBVhO9vq8H+yNBrQMGccNfSgwbwuHYm7BwxWQo/rICao9ED/Zz1H
         JB+695bOXMZ1T3hX1eJUhQG1pc2MxW0FSVtH1odbdwSyXK+8fymx6pz2xc6yzIbB1SF6
         RlMj2OAukpmEQerfsfvTSinZ6sWqrO9jH08o2gjP/lvG6sYP/8sltocWhVmVFbJBX3sP
         jSu7aKvaZ+nf5CJJRzebuNQykblG0GZtlnl7o6MoGHr41itc1Cpmx1FyefTFlgQKrdK6
         F2nw==
X-Gm-Message-State: AB4q+uHWpWyIXjrZei+gLyvP7oGLXfkMtBAru+rKb11x1yGlrWKzBkJi
	HM663OUs324Fn0c3zwhhFIYem1Uj+mo3X+7Kwv33G/KsS+lTNzfISrJy9Pq47QzoxNrGywFbpVR
	EYFHLFfGWifdU8VWTKaksKbU/FGnimPDDw+T4TJrpUafwAtGrBtQn1e/fxg==
X-Gm-Gg: AZFdTZct9jrZPIX05yJWRp/lifCa0EoGhx4u/Cqcmn+HJIIjmIH4qgaHNMI9XF/Bbi/
	JoAHow2WiPI4g2xTCH2pJ9LBtLpIIK98tBycjCTDgvjhHVm/zzQuLyZAW8QNupAoHYlFBBgf3Yq
	tPg+V6LUMpu2l1cbhLDbhldrdH9wH7zXBCfPTwWLEhZYalEI5y2vrFqaICQv0cTEScHtIk2FJgT
	aChfldtxIT0eHQMeU5mgOUSS5VDzSuLadSQVcnUbOdUBncONyMln2tkMLa0vQNc5Z1edRBbpTrN
	nWUI8fnuIWochRZg/Nk7wwIP1cVvbRPFh0KV7qYRqGU5WURsTSTAqiRKIQAZaxTJEt1z02Wa02S
	zSrsQOM6eCKQBNPvuxNezly9N2rs7C0j+tGfrNgPBoeW7f8SNKjxma0b/VJRpD35CvNL/7cj1NY
	WeAHD3Kb7rvZyycMIVQjVjw6xIh9x3jeA/s8gHyli+nKNO3fk9aEW9PWo=
X-Received: by 2002:a05:600c:4e94:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bd9e0ea7d9mr27128485e9.29.1797507753091;
        Thu, 17 Dec 2026 03:42:33 -0800 (PST)
X-Received: by 2002:a05:600c:4e94:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bd9e0ea7d9mr27126535e9.29.1797507750969;
        Thu, 17 Dec 2026 03:42:30 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm13474860f8f.39.2026.12.17.03.42.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:42:30 -0800 (PST)
Message-ID: <8708e420-9668-4d0d-a96a-e9ece3349ce4@redhat.com>
Date: Thu, 17 Dec 2026 12:42:29 +0100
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
Subject: Re: [PATCH net v1] net: fix skb->unreadable propagation in
 skb_split() and skb_shift()
To: netdev-bot+sashiko@kernel.org, almasrymina@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, horms@kernel.org,
 bsdhenrymartin@gmail.com, david@kernel.org, kaiyuanz@google.com,
 sdf@fomichev.me
References: <20261211202342.2015074-1-almasrymina@google.com>
 <179711034229.3136.9115964864373896957@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179711034229.3136.9115964864373896957@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/26 22:19, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] skb_shift() (net/core/skbuff.c) still leaves the destination
>    skb's unreadable flag wrong.

The above should be IMHO addressed in the same patch.


/P
