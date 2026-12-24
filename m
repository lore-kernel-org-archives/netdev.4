Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798117177;
	b=xYns58KFZwexod1/mfrUZgEf3mdWzE30kc1QQGrQdoIfk05WHqcIpK5jAuswYmC7sH2Q
	 sc1l1NE0b9EDyYW69dHk0n3+KpC8skdBuV/zPqSaynfUg1FkfVB/tqsz++m1UFZ6XYdC9
	 4oYpXF5YRp5uWrocUa7Stn1tGY1Kku30qIdE35JiGpROsyIfLWQZbGKCgN0vVXKobfWBS
	 iGI/0hKQqzmaUQcslw3Rn24G0CXLoyXGpdSI+Vgnfcjxa+TtiA5RugTD/9rEoGCc5NF5M
	 gMrz77TOcoVtBQZehUfNvwD/GnefMW97FsIExIJqxxk6ZBFhgaCe72ye0FM7bVbdWQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U+BVD5YsHJnzFtoIMGO+Vv7vGAM3iB5DRhc/5h/S2Ag=;
	b=XmM1uh/IWIyUMEmqaRhKfR1IpXpgKfa1jb+rrthrO8YR5gEQESlk+eSmLvUCn7zeqrYJ
	 4p3YwJWZulHcHH2uC9gHgypcUs+tquNcJkiJ6iwzQTG7CSr5CPj8SS2arFGAZWH3/Rw5T
	 OCJ4UouajluBDB68W22IwB1Hbt35y6rW12TH8/8ArmJbd6v2p9Vxm69rc6IGC1gGEivo2
	 DnG69g8mM6YK8Trm7lxwh3ydV8bAo3bO6famd5oQyZzXf07OyedCP4Pp0IdpnkGze2+3y
	 +IYdCxdNtyj0tsxiU5899XAEbSteUu0d99pQkZn+I60NiJZzMf1dgUhAkeWv5u/RpQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P12WjTYW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEF606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P12WjTYW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f76f7542edso20140685ad.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798117176; cv=none;
        d=google.com; s=arc-20260327;
        b=lOESqgC0gR9jR9mCprNnliK/BuGZSIifsF0oqX8KSY86hi9JJsIqKtWnLvIyc5Mp37
         IYHIunRp6LGB/a/FbnCgWUWrj1BX0w2wJPn/sbI1s8CbCmrXr6c4YGRPILbkJoKkg7ck
         KVGlPKkbFPxe4zird2RF7Ni2fHweUM+5RStzKFDVv3mRmiWTKT7tQufpK8Rm3LBWNAK1
         YAwjRfOl4shyfZKw5QhexM9JONj6FRHEgmP1ZdocHHeP7j8Q/HrmNO9Ga3qIooE9cNyL
         M+X+QsDabLbIV7nvIJVb3SVrbQ+YlsGJsOGTWb2Cw3VmtRO1MITY5iSqi5Mi3MkXlj4I
         eS5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U+BVD5YsHJnzFtoIMGO+Vv7vGAM3iB5DRhc/5h/S2Ag=;
        fh=wQv/7sHYS4EaDWiwvj/uzOJJNDE49ewZDs3i/8RtjMk=;
        b=cy/e4alc5gywZfmj+ANpuWRrK3iToAsKvkJ8DvtpefTLCq1QbChkj+7lmj6ajspP1U
         /B1PEnlEXFiipjlCajixdSHXjFCbAVwVyerctL/SzQ0dBgf8vPlsMmTMFskotwcywXYu
         DV5QOQprSd1QjNqa9CJ0P6vY5t1OIq2dgSBeeZipJ/44qNBo0iWyp83WvD5q/B5zANLf
         Egieez5QvJwCjRHaD0sTGHMrjvrZUlG+rZOF30PHu9LFv/TBc7lJN6GaZp7fwvbcUT9k
         5Srq5kTghRH+FMYQ6w9qJm9DklY7Wd5pvvRxubGB6QVPmOwyNA+zgfDCZ6DM7281zSJR
         s5RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798117176; x=1798721976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+BVD5YsHJnzFtoIMGO+Vv7vGAM3iB5DRhc/5h/S2Ag=;
        b=P12WjTYWm37N9l41JxXgn42ii4qUXZ3LwePCLcvMoHE7zp070kK0YK61SITHxnX3OI
         50w58nDH67mIFIYaFdG3at7q/12crh8N8BVd7xhIPA2+IXfv3qzj1JDsQPz/vX5NYEOw
         d2dlFsBPVIlC63EWMkAoqEL8f6pfC40eYRfWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117176; x=1798721976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+BVD5YsHJnzFtoIMGO+Vv7vGAM3iB5DRhc/5h/S2Ag=;
        b=dy+WHEthVHSLBkbKFhCdFUxl/IM27LyAVWGumqcAFFO65solRAY+JS1V7XRJVALbbT
         rlw+hGzohsn5wvtgGiQj/wqhbfn3+s9bV1Sclt9oNKbwsSbrgMOVTFd0sCpKhH0GiRH4
         dHo5oj51DtH4QAZOzVtJrXdOJv+mWR8YWHwNv/ZRZza0ktvFRux9IU+Bkz0C36TywnjF
         p6i+vy+4REoAP4Vxx/3ioH/Qewmwh4cYXBXqMEbuvoLMdV9tVbbBE1j2ZorDfhoTpnci
         wSmV1C1QjoEaz4/9gTnDLZENKz+KdBxrj741r6gW3XqGxfPVTrKO/NTyMzN2sNRazfY9
         n3bQ==
X-Forwarded-Encrypted: i=1; AL+hErHmFKgyQXfjp9Db1OmDGw/nT7zQ70X4Lm/Z2faJ3BD5LIM+4CFtHq7uApspiq7eXthQtkf0+sI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGZEg2547FHwJUDYhmaTCxrbZIeSkqou/kbHPAvpndMmbe+9KT
	/yg5cNebcCVh5NduuJ179q9wlbiPuwt7bOfP2nn3hc+qbnDBB3qI8Wi/GkMeHU4jfqWdNM7+PAw
	6EGvcLPI+uFJpfL/UsOYx7czoulrx3ZCuNX7dd9zr
X-Gm-Gg: AZFdTZcfxhbjnqp/xpL2/oqyi1GkV6I/qaQOhhlOzyVbSKN4Aciof+cSrUTrtktRKJz
	dHr7PxMJkL9A1CkDUCzbyYxZPb84zN1yfgX/boKRu2cJiXsPlIcmTHnTn816RcyqmIQKORc/q7/
	NAjRZhUrSQn22vYZA+YmoYZqp6rls/UFV2hODAg9guAgogs3zNGE0E358mycrFJUn9X2OcBJDKc
	iupAoAgc+GmKbXexpUSe/phKC3hNez17q4Z6mg+IYyX7ykN2t7TtEfE1CqQ97rlI7DaDWy6b9vn
	cQ3KvAOBJR0g4HLgGCIKi1kxqM8s9c70MeOKjbVNjoaVTJqc2yy5v+UL58M0GMsThVfNHcUb1+H
	9jAQMpNwMXKBfTqjKyufpc4CesYBxMPdt9h1mol7YVC0tQSY93Th24FKA03rfHWP+mi+1nbkwJf
	YlX1o4Xd/w+RQ3pLrPQVJqA6SxhcerKJy0Vai7NBgBBgkYwo6QXzPwkoPF/brRz7Rv1TGg8l4KN
	c0rxDHFgMRmcG7bOHoDi/4/WWwi0A==
X-Received: by 2002:a17:903:46cb:b0:2f7:39e5:48d2 with SMTP id
 d9443c01a7336-2f7722f972bmr76340485ad.13.1798117175886; Thu, 24 Dec 2026
 04:59:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221222319.9125-1-z2ad0nam@gmail.com> <20261224123309.28829-1-z2ad0nam@gmail.com>
In-Reply-To: <20261224123309.28829-1-z2ad0nam@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 24 Dec 2026 07:59:24 -0500
X-Gm-Features: Aa3M54qzdKblSi89O7or1__fzQXH0tc5VmehiVqaKsZKux5C7xS8IwrADfzCfp4
Message-ID: <CAM0EoM=zo34We9+hrcKSwxTj+qoAZzyEeVusTYyqjRZTbyOaww@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] net/sched, openvswitch: fix skb state after
 conntrack defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Aaron Conole <aconole@ovn.org>, 
	Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>, netdev@vger.kernel.org, 
	dev@openvswitch.org, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Paul Blakey <paulb@nvidia.com>, Yossi Kuperman <yossiku@nvidia.com>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:33=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> Hi Jamal,
>
> Sashiko found two more problems in v3, and I could reproduce both.
>

Give me time to take a closer look at both. I will get back to you
(hopefully today or tomorrow)

cheers,
jamal
> 1/3: when act_ct queues the first fragment and the netfilter
> PRE_ROUTING defrag hook completes the datagram, the skb keeps act_ct's
> nf_skip_egress and skips the egress hook of the output device.
> It could be fixed in inet_frag_reasm_prepare(), keeping the completing
> skb's tc_at_ingress, nf_skip_egress and tc_depth across skb_morph()
> for every user, or in act_ct, clearing them on the skb it hands to
> defrag. Both work here. Which would you prefer?
>
> 2/3: on ingress there is no check, so a first fragment from a tun
> device can make mirred send the datagram out without an Ethernet
> header. I'd save the length mirred would push (mac_len on ingress,
> the network offset otherwise) and drop unless the reassembled skb has
> a MAC header of that length, on both hooks, as the OVS patch does.
> Does that sound ok?
>
> pw-bot: cr
>
> Thanks,
> Sanghyun
