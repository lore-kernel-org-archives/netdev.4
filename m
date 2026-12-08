Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740588;
	b=0IwrG5SMmAkZ0zIDgeojXjouslJY2aQ181VbB7q21q4XKwbROPYaMkmdfCOBe1+SeaGF
	 N+dkAqsmyKRijm44D8QcEX4g/rZcDV/8qoys0zF2FEuf/eLTbI7Oa12kPHdAeTounAj9u
	 fnGL/bdQ1Cp9bxTi9u9V6UfKWDOFl+3JJ1pPqTvEScmxjZd9BwxQpQRKG8GtbhxF4olvT
	 HITR+mxXQs0wOhHm71DzP+KiPmT0zEsDwHvq2XS/eOnk2TPTxkKIlzORASMHXyTMP4nXT
	 bct+o4t6I5K9IeDvr3QDZ/eElqJyYRLeaeT1mI79pBGw4Bm+UmovilYZdaOnts3TK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z0s9yZr0RnWwJ+Nf0pXbR2tF26ZLTkEG646UlDr7TtE=;
	b=n52BaD4QU/mosuQH3HWRtMkf0Fa1mqsiubFGvs3ExRVfoeBYLZ1Mkrf8J7/sjd8siYLM
	 sMyIOADsWbwkV3TyRVEPTbKi4cwbgFIM1VVu8xdXxVO5FLXliwLZhB1XyX1JLVHPL/dw5
	 I6Aonp10F5J8tWe5VI2lM04b4MTT/QqjudeY/jzpUgGcNO4UJRPvPDw9EqppSOcSctd9i
	 q1Yg2CtrYTTWaiqqTKMXsNzII9mQPVos5iYsEIGbT2JWhXTqU0qwgaCa/g4LZo87eMnsd
	 35SYmQ4Cao8fqJLT5ZuRNjOlvFcT98wy6dwwjPM1EY5mDbDIVV6V8HoQUFJA9Qa1y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3pacwjc;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6314D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6314D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3pacwjc
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f1a4443407so25590145ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740588; x=1797345388; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z0s9yZr0RnWwJ+Nf0pXbR2tF26ZLTkEG646UlDr7TtE=;
        b=v3pacwjcSLimyH4Cedvacys8fbfNyZexVUq/XkDCButnG0QPrtlzYvwo8cc3yCWTxW
         oWV4E57LPByH8ZRdhTyy3PhRM0kquwPRCWzgpnlhprwffVJdJyEdIHO6sItKRTJSfvhh
         Abp+GHqqx+4KgR0R2Ahw7CAWosDsvYbDZzVXoLUIc0cV6AWaSmgm1agf0lWY/X6nptRP
         do+dyXBPBU3rKHe7XyvAH4FjC+gS+KTwumGmeY0QkWT1GgOkQhfKjHAF40C6c2H1Aqg7
         HsFp381QPHpDwRqtM4as0P43phUTksfmlXORigelsz8XPY2YzX91amvwsDBL4G8P+kCQ
         h/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740588; x=1797345388;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z0s9yZr0RnWwJ+Nf0pXbR2tF26ZLTkEG646UlDr7TtE=;
        b=2VT+ZB/q53EHHDJHnzkyMiDbOba84+PqrN/HswuF0Wga4DExTEO02e/8WYl57jrmnq
         8oNNsB4kPSLdaY16DsNcZB1FEAXwQMSf+lQ5cVNWRZehQra5qLqdYYqIo6giSz5nZ0hC
         NN2MM2djxj1qt8qa5TA7LIS1Q0PH1sM9bWGhVcnuPSozt3y7gzGVw11kurrMVu14UrPO
         xfoDys++N6xjslyRzuJ+NG+yUWYSABg/G5U+kZPEl478LsaLf4WfA1orrNnaMqUKlrZX
         WaA7+tU/mmWp0LHXEUnh/g7qeYV/yMo2QWia3Eih8FsVfN00bPpNlttic/QEAPUXQu8S
         24tA==
X-Gm-Message-State: AB4q+uF7nthPexkNwHohl6l5LxAeFmmH3lIlLFSYadRo0LuCAoO/boNW
	cQ9NScq9C2hES3Ny6+jPhe12r7sqRfCGlMoHZvp92flXh82ZujsTCkZPRp9W6PLcIpc=
X-Gm-Gg: AZFdTZea5a0vFXOKPHBYGMN5hAL4HEFd4lKFVU4b/0ASQov2/lLplcYbbVnVULWKP4z
	N4mZ0vpchtZ7Rks73EoHe5WtLYer2mdlnbM9dB6dVYBcgyB/0QTWpSKOv5YnjR/7PApt83AOEEE
	0iPm7iIalhNcWzAAfcKX/krA59/rLS1+LIKk5qcprtqIY5Z9uQTgNa1kEc92PP0OeLYG/601Qqb
	6x1dR/CGPTQcw/ys+4/TYW+KSSsc6xszsMacCsJ5ZGBmt5HC+0Uu/Ig0bacobOVw6kDw1ap3nCG
	FHboGc1Jikufuqv/GHMKyjvJ4iD17Ops6r8CoRiddGqify0HbLNjy76cp6Jy2aV5hCHLZ86uVkd
	aYUTXpXZ5LzMasEqK+Wz/FJpxgMnQgqHuxqX3LjgIgeFRZygOyJMHbl6Q1Rgg0y47LaWD6KpKNX
	NDQs3eOQi4AeloJtHcfkxT8b+Wczto77AaT+eDz0WcwRTihq0QFE9pzjpCwJTJ1buNEUej5py2M
	e0y7HnwNno+SoxPihrVED+pBTjdkHwI7owZht4X3hCo/TTx1DxDn3ijkR5SR7KUdIdYzdXL7N/N
	509spfUzCUpMXoLOqdbxmDL4709AT67jv0DB76amQ16qlUgu0yM9hwR4Xv6ikWq7Jvl620upvVV
	1AxsAZ5AoXGXEBGlAVDeIgJa3KB2H+3A=
X-Received: by 2002:a17:902:db11:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f1b9ffe9dfmr148408075ad.4.1796740587386;
        Tue, 08 Dec 2026 06:36:27 -0800 (PST)
Received: from reply.eml (n11212047167.netvigator.com. [112.120.47.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm71159745ad.66.2026.12.08.06.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:27 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org, dev@openvswitch.org,
 Aaron Conole <aconole@redhat.com>, Eelco Chaudron <echaudro@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Vega <vega@nebusec.ai>,
 Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: Re: [PATCH net] openvswitch: keep CT limit pointer type in teardown
Date: Tue, 08 Dec 2026 22:36:00 +0800
Message-ID: <20261208223600.82300-reply-xuyuqiabc@gmail.com>
In-Reply-To: <1efb814c-9628-408e-a267-f5f22ec31c29@ovn.org>
References: <20261208202112.54949-1-xuyuqiabc@gmail.com>
 <1efb814c-9628-408e-a267-f5f22ec31c29@ovn.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ilya,

Thanks, both points are fair.

> Why this is not a problem for all other instances of
> rcu_replace_pointer throughout kernel code?  I do not see any of them
> casting NULL to something else.

You are right, the cast was wrong.  The other call sites assign the result
to a variable of the real pointer type, so the macro's __tmp already has
that type.  Our helper declared the return as void *, which forced the
struct ovs_ct_limit_info * value through void * and that is what sparse
flagged.  The fix is to give the helper the real type:

    static struct ovs_ct_limit_info *
    ovs_ct_limit_exit_start(struct ovs_net *ovs_net)

and to take the same type in ovs_ct_limit_exit_finish().  The NULL
replacement argument stays as is, like every other user.

> BTW, there is no real point having this in net.  Should be able to go to
> net-next instead.

Agreed, reposting as [PATCH net-next].

Thanks,
Yuqi

