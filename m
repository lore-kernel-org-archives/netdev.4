Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934452;
	b=21oSPHt3Ts6LnJbyf/SrEFBhgW0n7UTvoxqPpc22ft1AG+7grZBEaYpCWvGBO2KOejqY
	 YBK/ig1gIVathETGtdG4MfE5Lp6GdgX8aPDgqCj6CVkclEA2XH7uxj1SueRgOC0zzwJiD
	 4PJNpug5N+WgJ7VjZfpS7K1uxcD7sntFdOQrYspEyQOEx7QkygW9q3xrKBvyLzVDVi30M
	 wW0urxQKsgD53aPaGOFpOgt299TPCfyAIpToVJ6rgzgjbf3pv4S5A5FzZg1CIgXLa3zDW
	 H/JWHnxOZFZt0i68aeY8/vZd8fsrvG9RaiPk82PCAEwWzsdOjrMgGDlrG8DmR3MRy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934452;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To;
	bh=Jz+lVEwLxczhuOE+5SX8rUPC1te5GB9cwIcpCiHFp1c=;
	b=PmwNWpsyL5xZBWhFe9V1LTvDudIvifOCYX4WjEGZKjYyZlEUEx4d73ByGQ918r2MyYC7
	 QMBQmWqxqdQZS08I1+fVr5KwQjRl04gTDTOeObDli/2BKf99j+xSoUEE47rM8Exl+PS0q
	 RHLzp8uYP5ODTKWe+bOy+lmWhGoIUjnpqNW9JR26jr7m7nXwV3DqPn+O5qZyedZDQi7fL
	 1iSegVXFCEywBMxnOUZIJmRVbC1ObSbwKzaudkZBIDBgj2Jf6iCcxHPbOu0oFyu0ZLjFa
	 DVEe9HJ5OV18vaFDm7FaI7CSDPqOMHYT/UxkhtjvgHZ62Su4aId2DoVV+4Mn/MdkZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Ls/rYvp5";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ndhilkrr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D985C606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D985C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ls/rYvp5;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ndhilkrr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796934450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Jz+lVEwLxczhuOE+5SX8rUPC1te5GB9cwIcpCiHFp1c=;
	b=Ls/rYvp5xTUhrMRrntFKNWq8zvFP368Jnnp8Lb8qGm0mQkR/DoGKvfveT3hrPXo2NC75gR
	AyiZBnWIY1tZYzp9SEhSWyEoUgGyE79vhhDRUl0ySLugTCyvWdKeLvBUCdjihf6YrnzLb2
	XXgUIFgTPSUyWKM9Y6yqgacshsdKFx8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-169-q98FBfrwM96niv8Nl-syfA-1; Thu, 10 Dec 2026 20:27:28 +0000
X-MC-Unique: q98FBfrwM96niv8Nl-syfA-1
X-Mimecast-MFC-AGG-ID: q98FBfrwM96niv8Nl-syfA_1796934448
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so9319705e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796934447; x=1797539247; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jz+lVEwLxczhuOE+5SX8rUPC1te5GB9cwIcpCiHFp1c=;
        b=ndhilkrr9YIlCtPh3PFzNCYbTnkHamsy+K+yH/rAb28EDPE6SnU4cnc6Kg6BJn+3to
         exxODrJ4CzEC0I7D/lFDvWjnErR7KHA9Yj2soHgxHqTnM3V+eqKLEEJNWAHgCTdf+/qn
         3oO0t+eGwBApaFGk6xTOsrEadDthh0daWY+jSUZ2kG0QdkUO9sRP1yQzmizkEmxpKn8t
         SzY5bVpNW21LL1fS41R6nrjGIfTEbwPhUpI9/ZFmUBijI1mpTU3CmYBA0fk0KNWDAJfR
         bCYWM4ijm63XrtEiqY5oevGrHCnydKyOvx6SrlaVlOx7vd2c19Ps4xBawJMngxzxlG2p
         VqSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934447; x=1797539247;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz+lVEwLxczhuOE+5SX8rUPC1te5GB9cwIcpCiHFp1c=;
        b=j950oiPy6w9leUMU+/f4Dw/QsDhRADKtWk+/LtPUr0Hmulo3SiuIFyZzO/Jod1MRJ8
         82Vs3xQ+Gj8qktiK0kPpfdjGX7o47ijAZvehqi+Xx8L7aGFmpzWl9Y1IRZkkrdH15e5K
         i1+uw0w6LvUorS7AF1aiqCSHtWaxTi9m1wISON0UjbD5ZUNTIXmAuKNZ7QjfsKEFQ9qz
         8YjHazPimfpwBUB9RkWu0Th7cV7nQuwMIPIvriR2zC8rY3tEUlZ2sZS2iIrpEpBgkR61
         o2twUxUJs+ZDRJIBaPUJOJqV+yq2Jnl8+ISk+pX5s4FKEKexxrFs2+CoZhNSOWoczIoQ
         g3MQ==
X-Forwarded-Encrypted: i=1; AL+hErHv+mMj6YdvMby9Lk/Wi0XSbw4/r6dZb6cGRr4lbgzTLDLGUCROuCumPiqNddDjoy9HLN1unI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p1GwZ32dsyMXuMFCdtooueosQSnXm+CZ4cptRcHnkhI5AJ8uH
	sWtszqiv2g28zHgagysjVF5rDH5p5Jrj1FCGnSINM52Df76eI/3Ua0Et9iYgtyx1LdkAzoED7gG
	hD4Gq4ALYMgw2lwlK833kRin3BOuuFF/+Sprw3/kojukbdrNwKTunXJR+jCJcKABdXg==
X-Gm-Gg: AZFdTZfSsgkIRm01HCKWSq7GFJPN02Qpoey3/C7+UqvjoFPx4sPfzNNrDSQfuW2WYqF
	guoaltGp/QaxiHXdZIC7POjI31C9F9LNAQvS+D49g/jqWSfhnkfO8ZExXg5rMEhNmEe61Lnpfok
	JBG9uVrD5p1lkoCnA1ev8RTpub3/e7ZitJd6DMqNZIftJmUx+0NXcjxn5M7Q07gi45jW31dqvOb
	HvvU2RrIuBjr5ihP028ULtwUvRqnJOAgq9Fn0zjYR/r7sFgOsOfZNp7GvgKsGkRCQVxfOjCeEVf
	96mzrdLjDodg1G9AC+sr9WYTDoaON7omH3cemdGCCZCr/n/c6FlLHBjR7Ekavs0pqwYt8haB4FH
	7vOZ7Q0vV/c9ibyfUvj2sEhX1CPbLnTK8X73Y4TfVhPpC3D9TpQv9XIJMJ48wyBOtYUalpw+LSu
	QfmKOa3Yutb8nBdBRlHUp28k0aMEFDxJM=
X-Received: by 2002:a05:600c:c089:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc286eaebbmr3378375e9.17.1796934447636;
        Thu, 10 Dec 2026 12:27:27 -0800 (PST)
X-Received: by 2002:a05:600c:c089:b0:4bc:2614:89bb with SMTP id 5b1f17b1804b1-4bc286eaebbmr3378065e9.17.1796934447297;
        Thu, 10 Dec 2026 12:27:27 -0800 (PST)
Received: from localhost (p200300cc9f174ae238c68dc9ccaa50ae.dip0.t-ipconnect.de. [2003:cc:9f17:4ae2:38c6:8dc9:ccaa:50ae])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28897d8asm3233315e9.10.2026.12.10.12.27.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:27:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:27:25 +0100
Message-Id: <DNHC3JWN8X4D.IM017E0JYIB3@redhat.com>
Subject: Re: [PATCH net] selftests: hsr: allow expected duplicates in the
 clean link tests
From: "Felix Maurer" <fmaurer@redhat.com>
To: <caoping@cmss.chinamobile.com>, <fmaurer@redhat.com>, <kuba@kernel.org>
Cc: <pabeni@redhat.com>, <shuah@kernel.org>, <netdev@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261209033838.3628193-1-caoping@cmss.chinamobile.com>
In-Reply-To: <20261209033838.3628193-1-caoping@cmss.chinamobile.com>

Hi Caoping,

Thanks for sending this patch. I have seen occasional duplicates in
these tests recently, especially on architectures other than x86 because
the whole thing is timing related. I'm not sure that your fix is the
right thing to do, though; please see my comments inline.

On Wed Dec 9, 2026 at 4:38 AM CET, caoping wrote:
> From: caoping <caoping@cmss.chinamobile.com>
>
> test_clean() and test_cut_link() run a 400 packet ping at a 10ms
> interval, so the measurement spans four seconds.
>
> The duplicate detection records seen sequence numbers in blocks selected
> by seq_nr >> HSR_SEQ_BLOCK_SHIFT (hsr_framereg.h). A block is stamped
> when it is created and is not refreshed while the block stays in use, so
> a block whose sequence range is not touched for HSR_ENTRY_FORGET_TIME
> (400ms, hsr_main.h) is dropped on the next lookup and its whole range
> counts as unseen again.

No, this is not the reason for the observed duplicates. The range in the
block is touched all the time during the test. The problem is that the
with the packet pacing in the test (1 packet every 10ms) the timestamp
of a block (64 sequence numbers) expires while there are still sequence
numbers for this block arriving. All sequence numbers of a block only
arrive after 64 * 10ms =3D 640ms.

When we're close to the expiry time of the block and if one duplicate
arrives / is processed before the block expires and the other one after
the block expired (leading to a new block), both duplicates are
accepted.

Apparently such timing occurs more frequently on some architectures than
on others.

> Increasing sequence numbers keep creating new
> blocks, so over a four second run a frame that is retransmitted by HSR on
> the second path can land in a range whose block was already recycled and
> be delivered twice.

This is also not correct. The test doesn't touch a sufficient number of
blocks to start recycling them. The issue is the expiration of the
block.

> The duplicate discard algorithm of IEC 62439-3 is allowed to accept an
> occasional duplicate, so this is expected behaviour and says nothing
> about link health.

I think that under perfect conditions we should be careful to accept too
many duplicates. I agree that some may be okay but always accepting 10%
duplicates doesn't sound optimal to me.

I have two other ideas: 1) we could just send at a faster pace (e.g.,
5ms) which would make the block expiry not an issue anymore because all
sequence numbers of a block arrive in less than the ENTRY_FORGET_TIME;
or 2) try a pace so that the ENTRY_FORGET_TIME isn't a multiple of the
pace.

What's your thought on that?

> Both tests pass accepted_dups=3D0, so a single such frame makes them fail=
.
> The shorter pings in hsr_ping.sh and prp_ping.sh cover one second, never
> cross an expiry boundary, and do not fail.
>
> On the netdev CI the failure rate was 7 of 192 runs, all of them in these
> two tests: six on test_clean() (HSRv0 twice, HSRv1, PRP) and one on
> test_cut_link() with PRP. Running the test locally on a 7.4.0-rc5 based
> kernel failed 2 of 13 times, with one and two duplicate frames. The
> packet loss tests use accepted_dups=3D40 and never failed in the same 192
> runs.
>
> Use the same 40 frame margin as the packet loss tests. This was checked
> to still catch real faults: with both slave links of the source node
> forced down before the run, test_cut_link() fails with
> "Unexpected packet loss (100%)".

This is testing a very different property. Just because 100% packet loss
on both links is found by the test, it's not automatically good for
testing the behavior in regards to accepted duplicates.

> Signed-off-by: Caoping <caoping@cmss.chinamobile.com>
> ---
>  tools/testing/selftests/net/hsr/link_faults.sh | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/net/hsr/link_faults.sh b/tools/testi=
ng/selftests/net/hsr/link_faults.sh
> index be526281571c..90af82040314 100755
> --- a/tools/testing/selftests/net/hsr/link_faults.sh
> +++ b/tools/testing/selftests/net/hsr/link_faults.sh
> @@ -214,7 +214,12 @@ test_clean()
>  		return
>  	fi
>
> -	check_ping "$node1" "100.64.0.2" 0
> +	# check_ping() sends 400 frames at a 10ms interval. Sequence numbers
> +	# advance fast enough to recycle detection blocks, and a frame that
> +	# arrives after its block expired can be delivered twice. That is
> +	# expected for HSR and PRP, so allow the same margin as the packet
> +	# loss tests.
> +	check_ping "$node1" "100.64.0.2" 40

The comment is inaccurate (see above). But in any case: please do not
add description of implementation details far apart from the
implementation. This comment is almost guaranteed to go out of sync with
the test implementation.

Thanks,
   Felix


>  	log_test "${tname}"
>  }
> @@ -254,7 +259,7 @@ test_cut_link()
>  		log_info "Cutting link"
>  		ip -net "$node1" link set vethB down
>  	) &
> -	check_ping "$node1" "100.64.0.2" 0
> +	check_ping "$node1" "100.64.0.2" 40
>
>  	wait
>  	log_test "${tname}"
>
> base-commit: 229a3df3965f65d673a40b89433518812091eee5


