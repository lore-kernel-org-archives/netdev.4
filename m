Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012484;
	b=KDyb7lM8KhWfh+kg12+otoOfCabCEn+CpgSHCooJLx7ojK1flfVnoEo9Foqu2PJdCw6A
	 xJrgtvgguhdURs+J9iJ013soNUkevOCBUbs2madWiuOVI257ftI8LTBNuWHXt2Po8BfT9
	 u3I5UieF9/QxPogX8+No1ig1M0NXYKIcZ0wiXQF3MiT7tE6kx7kIHeLnGNNvyHiUgE1hN
	 pEIIiTRbPSMPd5MklNczJiGq3HB7DrM3FNrLUkEh2End9Y0jib4X1kCGynG0stOP7VUv0
	 8WyrH3kRqcHtI/7thtfNshkIFLTWcjv4w70z5PvSLdxevIZ078koxxDzrbPJFYtUQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mig1TuZbtaux2vGrQCU2IgER9XJMxOAZgmTQJhAhjJI=;
	b=jYFkYRyvIVojEw8nfUwBRjahLMbvNlihexCBJ4Tt8fPzfXrrNkf+ZpbmkMHj92Dg8wc7
	 5r6up81bz29ApbobmG4O/bqD+8Hz3sVSitchYBbCsCM1l6LJEaBBZng6stljrdKxJmVB1
	 /O409/8aprRDBlkrp/N32ebzVVLzWy8qHI+jbS6yWWHGGaN4Oe5CoqTTSi9UGWKZjcjF9
	 ITb3oz+aBR0HRO3L69sMkr7Zn7HAPf7sLA7I/t5M/HysH7639lMPq6EW1envYnfUPVJ4x
	 Ui+Xgv53/O+ybED1zaB5QatAHKS8Ghfav+UsOlDyy3BuFQ1lA4C0pPxXz3h3QztCTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YOBKyEpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C011606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YOBKyEpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330381F000D9;
	Wed, 23 Dec 2026 07:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798012483;
	bh=Mig1TuZbtaux2vGrQCU2IgER9XJMxOAZgmTQJhAhjJI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YOBKyEpXzmNgLLaPOBZUUvYEUcJ32uvnkdGsMaqT8qQ8iM5iCaNSdLfpAeQFSdAL9
	 Ood+hWFlW49gtBgBAk6mvq4K8pQVzImw6bVJAfH6ya3VR3E2B3Z+CZp/M/TLt7bYf7
	 zx1RYPFwMJZs/vrcIoBx51Z5dy02T+tUxU+HqBIQ=
Date: Wed, 23 Dec 2026 08:50:30 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Anh Quynh <quynhanhhh75@gmail.com>
Cc: security@kernel.org, mst@redhat.com, jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org
Subject: Re: [Bug Report] virtio_net: unvalidated device-stats reply -> OOB
 write (device-controlled offset and value, up to ~3 MB) and infinite-loop
 DoS (VIRTIO_NET_F_DEVICE_STATS)
Message-ID: <2026122306-constant-flight-0f7a@gregkh>
References: <CAOzJNUROL0BrCo0rAeizPSF8RCYjxtgQOyjbngrAJwzkfS+NZA@mail.gmail.com>
 <CAOzJNURS++DCK6k5SgysJdvF4mkrQ7r_P05x=usN5VDoz0x6iQ@mail.gmail.com>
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
In-Reply-To: <CAOzJNURS++DCK6k5SgysJdvF4mkrQ7r_P05x=usN5VDoz0x6iQ@mail.gmail.com>

On Wed, Dec 23, 2026 at 02:40:36PM +0700, Anh Quynh wrote:
>   Apologies for missing the subject line in my previous email. Please
> find the complete report and proposed patches attached below.

As this is sent to a public list, just send the patches normally as
that's how to get them reviewed and accepted.

thanks,

greg k-h
