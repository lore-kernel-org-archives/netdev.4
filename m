Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364541;
	b=r3mUJr/gSoDqqlfzQ7QikkOJlh9y4UP9pE2IkAg+/V5O8ie4bpUabxOXaybi43vTQD9I
	 +P1/039PtNlEQrHnZy051NjXf9dvym51v2yYXheFLm5WX0xHAX5t3XRkfXJYByK3YzN+B
	 r9vukle2+CVoAZ9PUNL2L+zqbZxIzRvLmlZDj0yhgPJ+Qj9vyxhPNtXGpiCN+q/857klO
	 /os2I3gVMgFF4Sc5Nkhze+fvJqDbOr15vRweBntTNIM9tPCLiLdxypreB3quYt027lNSF
	 ZRfSi2CCVdnCeDmoYQ61E30w+egPXxs6wa2g/8e1TTRXljUlUJQi/1TGvACXn75TzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ey674AOnPJXtFVLB83viOgrFZZhWSFD4Dq0jzzRsZQg=;
	b=bAMtX/2I7kOI2lrQbhzwXsvm1aDgT8QR+qc+UI0zvXkC91fUJf7O0sUFo5Cd7s5j1pgQ
	 8dOdmcr8Z5NPZDwdhyG3a8+EFUWB1Z/s4i5v2QDjuqDN3/KLHLS2A2VA7FtRFJgYTfG3s
	 ulfkJTsjbNaIp2hezXK593MO8ztPrb8BBSVJVzHZjF/a7qrHIIXsacyyOjwFIXcZXKkBX
	 7zNMRXW4WsNhdgryZATvLii9E3tV63g2baLNbvF044UsjegtFRzVSDv3LyhNExkItu2wT
	 2xynRqHfoigrjujU019qGEw7FCfOmnbzLRdmIQG4vqQri+BsYxqtACkM6JP1ddw0rFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/04j8AX";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316B4606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/04j8AX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so807276eec.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 22:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364540; x=1796969340; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ey674AOnPJXtFVLB83viOgrFZZhWSFD4Dq0jzzRsZQg=;
        b=n/04j8AXEShg+OZM694MzfpIPM2iTBQ5UJLylJXqL6Tq5PJpthXsoLA7/gwl0kFwIs
         6UepbmpsZ6PqJjBqxRyS5wpMuHpgZouKPgxekIkx4cWd3Q6yrdobllKyH1icpb26ZmEc
         Lk7BCaYis4as6HA83zL4p1NDXdCR3G6udn2AM2IK11IRxyFZwc8fFxL6oHVN5J1uC8aZ
         eb9tdbK/5KNUSpcnSzl0rJAIYKPgDAnHZ6nMn5S0kNf4hNiW3TV76PHceckWvg+GDgJx
         BEn28qj9JO28fUtkokmJggnQIVHj1UhIolYXH+8CyLBUkIGTzpjJun+bPM6doXMAz+fL
         +daw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364540; x=1796969340;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ey674AOnPJXtFVLB83viOgrFZZhWSFD4Dq0jzzRsZQg=;
        b=xxR361z3IOL7dTqrPxpVJ6+ruqnsups2mbMqArJCSevmAjVdSMIzbi0VQSq2vvGwcs
         RuUZnbIYIeV8V4KC+4MKhjngB5jfrCOU9ndgdWqBsCWJbQX4HLy3gbI1f2JZzznrxl5w
         gZfo1JR0ZDckD4EzF/hDlVLRuom4dBfNsdVlSUgmtx2PeYUN5rK+BcJ8pxmd9V4nckd2
         XHLjBqknB6fyrY2m2zAADbE9+RNaa7PmzKvk+SsH+MrFtxIdMfi0OaD6IFIK5aV8ayUV
         wBkse+CYgXUqzrsrpm88ThmmjPwSuNcInwZJEKJTqZ3201mzVW+oTDDYdQHHd9TjFsXc
         XL1w==
X-Forwarded-Encrypted: i=1; AL+hErFRoxsFhSaPzOOp3Fr3EySAQ7rilPBQ41r19JSWAR5Jm0rphQznRf8hwn8xOtN5PkO1raUVbmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++qE4TVc+DfjYImVyXfLeZ/q+GnltX7NPznOhlEZVXz2xhcx3m
	bR3E600rekNeoRqPm8taU01DQYU3cUepOgC98qIkZgkzxKjSCWpttcQSYRYBCg==
X-Gm-Gg: AZFdTZdeFBJZ0+5fTf5obZJGkGZ3EqIC8KdkFSO0of3jPwCtS5jLsMos77cIMxeeqvn
	Nl7kXJ9/lKkflMYJiD0UtDp2HKM/8CMhf6hpmIFDVQLTSNL4YM4ZjefmZEb7T//F3F91B6pR1fz
	J744dH6rzV6PX9Jgnp0YV6hxohwkEVxuaX+RhW6L1fSkTKIJ/NZmx5QOHy7ofjHPx9YtMJ/+6gi
	nGPtHSmCGWSX/VT5p7wjnoSliHEMYaKeihMPmHeb4E7v6cVCZHQnvtV1/VvhCCbzyfnRXIz+HrK
	i1nYyC6t01pue7VOobzUr4Q/ekrPPy7cT94EINC/fq5/K5hU93RcowUqZD46Z5hz/YjVRc2upvU
	GOBhUseQo4MYFZPANsR4/dT5XLJD8epJd70a7rcyWVKnQzBud9/VYfYtdD3u0gCJaG5HUmvFCb3
	te6r0c2pa+O1tBEY7tuAp6Ai1g9ssDITu6anM9srXF7KCPY+0h1Ph2lshsULCxlFzOtB5+3EsuQ
	9HE+qVRJDCXpD5RPvjjMII5KclmkylDps+zfrYROAL4z6u2y6pjuDxm258NKBlZ28RKA+6MARpS
	xlon0k1Uuug8WE+N0H/cYIQUi5i9bSEJd1BdqWlHFRsdEse/Sw==
X-Received: by 2002:a05:693c:60c6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-38752164c42mr1283762eec.17.1796364540096;
        Thu, 03 Dec 2026 22:09:00 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:60::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm5351712eec.10.2026.12.03.22.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:08:59 -0800 (PST)
Date: Thu, 3 Dec 2026 22:08:29 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Joe Damato <joe@dama.to>, Narcisa Vasile <narcisav.kernel@gmail.com>,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] eth: bnxt: split TX buffers that don't fit in a
 single BD
Message-ID: <axJY3Zv8FehWrVQV@gmail.com>
References: <20261201030158.28732-1-narcisav.kernel@gmail.com>
 <aw8hd3g3MPOv72O2@devvm20253.cco0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw8hd3g3MPOv72O2@devvm20253.cco0.facebook.com>

On Tue, Dec 01, 2026 at 11:35:19AM -0800, Joe Damato wrote:
> > Fixes: b6488b161ab2 ("bnxt: Use generic HBH removal helper in tx path")
> 
> idk how backports work but IIUC the patch relies on behavior introduced by
> commit 3cb430e62c83 ("net: bnxt: Use dma_unmap_len for TX completion
> unmapping"), so i think if this is backported to trees before that commit it
> might introduce a new bug.
> 
> so i think (?) it can only be backported to 7.1 but not further back.
> 
> maybe the commit message should say that and add a CC line for stable to
> let them know it can only be backported as far back as 7.1.
> 
> As an example check [1].
> 
> [1]: https://lore.kernel.org/netdev/20260518-b4-unix-recv-wait-hotfix-v2-1-83e29ce8ad31@google.com/
> 
> All the above said:
> 
> Reviewed-by: Joe Damato <joe@dama.to>

Fixed in v3. Thanks for pointing this out and for the example, Joe!

