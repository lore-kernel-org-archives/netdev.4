Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282635;
	b=eiaKVQqK2RF/jbA5zSljB+eatfnN2IjdLZdkITsw7M3uDO/+XUf8uVIW/948YZskUilb
	 zk0fHLc6smgFqFGxX3xVKij6fGn9wd4n3u5pejpe8qQQssrgYby69i0t2U/yss3dDgV9m
	 ygVv8Yjfe64YVMtHFucqfJo3BOnjnKrbkWbMzjOkqQPc1ov32glG0WSiqBSReiuZL0dVn
	 9NmxfzIUYa3tYLyyBVdltsnNJXq8gEy+lp2fNTN7a6ZC6Ejj22uc37rdV0lF+OX6h+e/O
	 4IeFLf99cunPHiVvulO4V7cu6cVraMcWgUjKmPHsZ6/rE3ZpzYCil6TKD2uztplxMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282635;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mI0u1NTVXeXNDYYDDgV6Nk0LJFElno57tvC8PK/2Gw4=;
	b=pIB564ccSK/vlMUPAPJ9pdJ4KWlT8NoinEUCOzu42jbIi1b0VUVAimHG704C243DY/mE
	 tlVnZDP8keUYS2f5K4zdUIahUXNNkaG2QNRS6r1SNiHk9QBDcECvrr9iSycLSzj3us386
	 25DgfIs0TzAa+8kY+l5378syrnCHJfHHc5luSHzKfi2lEjzlIAu6OKFqde2gEK4LATHn8
	 nxpAbiRKBvvx7HCX0IKyx7U5PawCw9C51ilZYTKxuygCsREzIxk+RqJt1dP0PTrxmZeSn
	 +50qmreRW3CKIsMdxDVQTGICCd27wRlckSzAmgueHQAaeMirUOYjSYvKZLJV8bJ31BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ys6xt2Bq;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1A6606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ys6xt2Bq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mI0u1NTVXeXNDYYDDgV6Nk0LJFElno57tvC8PK/2Gw4=; b=ys6xt2BqbokJDBPdqlqWV+JVFV
	txkvCWE+nYmIqvQOTpjBxYNcZMB4ZSVeSGDg/us/BaT9XvSxAL36ZujY7pcQAGdID+5o8SMrbvNjt
	gjKXkrwFH8mjJvkxl2si9ppaJEpHRKCp/EkYSJCqZSUryfZ+5he8T7DhXdjv7BP5SXxk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xhPSU-0077eD-N1; Sat, 26 Dec 2026 11:57:06 +0100
Date: Sat, 26 Dec 2026 11:57:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Roi Levi <roeilev321_@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] ethernet: enc28j60: don't read/write ethernet FCS
 as skb data by default
Message-ID: <3594a8f0-3a6c-4d6e-a276-29183f3bb1d5@lunn.ch>
References: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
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
In-Reply-To: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>

On Sat, Dec 26, 2026 at 12:29:41PM +0200, Roi Levi wrote:
> enc28j60_hw_rx() prepares a packet for netif_rx(). To determine the length
> of the packet it reads the Receive Status Vector of the packet received by
> the hardware. After the packet length is read and saved in len, the path
> calls netdev_alloc_skb() to allocate len(gth) size of packet.
> 
> However, according to the data sheet, the length field inside the rsv
> includes the CRC/FCS fields of the packet, so I made sure to first check if
> the user requested that the FCS should be appended to the packet data, and
> if not, trim it off.
> 
> Note that I've put the subtraction of the len variable only after the
> various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
> does include the CRC/FCS in its calculation.
> 
> Signed-off-by: Roi Levi <roeilev321_@outlook.com>

You tagged this for the net tree. Why?

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

	Andrew
