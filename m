Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192248;
	b=0NmdJu+60XSTYztmXPKH4J9zD27qWg5j+86k5slg6IvTM550iUiwU5qmG+MzLZ1QnubC
	 AKwvPeoL7m8cv56i23rpbA5KC/fh71193xPMDX4er3MUtsLyIxHiKIBxUM/Dcj+6kp2cE
	 d0WJq0kM6pdhdMDiI8ZtCYD1F+RPmSsitX0GX8GIa4nnG9f7IwmElThskmFw9yd9CDmH3
	 TlVsOj7NQL45L0sMR1BPKZx7PWfh3oCPiY89OD6J3QvezsglIPwOmYrNB0O7FPmjGC7dC
	 Z/Xx7SqFs5GoDWA4VLWNHiEJiMqQeKP7TuTK/dC2iwHvU9mLWjsD3kd64mjMomOj7Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
	b=W1ufTf07nyVGEPAnD5OPg62p6SFW7OEPfUb3QmpryfpB+Xgo9Bnv3RFv+v06J/D1ZpP+
	 TE50hQI+qvBfoPoago0e+NBy1irpGyPbpRlplSXhc9+EOb7QsglWBUd9tNGwFx0YcVQgs
	 dzfYQXRzvPXok8h5jmArHOS+r1YpD5LV9yRQPNSan0ygV61pJDL7ZkCN8Xv3JQx6beqGf
	 d/jo1cxgdnvFpmU/20MMIuefYjiEHez7s15UhBbRq55GM4iFclrfCjcYcLBWk2gZkc10Q
	 5oE2ajGIGFU4gc3zSr3m8i5yg0qfgg7k1MRK+91mZLEVpnutMFdkSOLO/AZh0JzjY7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C51D606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C51D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2223896366b.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:17:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192247; cv=none;
        d=google.com; s=arc-20260327;
        b=ESDUlw73wqYF9DYbBvStJPdMcyFqKBdXGnPafjULAVLHav3tZyYassxOH2yfFXrxtS
         fl9IvpUa2RGpdKLzz3DDpaShQCMxhXNXdRKYbsk+iArCiBrL/ropOUJBykqiRq9H31lT
         fm1x7ME1OxvInkVlNGl6SqJmDUFd5/pGbS/lenZ35+BecUXwnEpw/Iv/AvXBfsyEf932
         mgaIgf6OVYe+2sQc0OtQ62d6FiJhDb8lOp/U/J+6ZmAvCKe9OXdG3+D4eFqRm45bO/p0
         ZFP9kZrz1UUr2QPZZI7TShQ/xSX41s09OxSlRLQHTNam4KhdKTHFT9qTiCBns9ZBKGgZ
         GNxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        fh=ZV5oSiFT9s2BBrc8XwibuMkpfUUImuJUxDENZtIXBHY=;
        b=Ukso/WBLCA7kgd+oObWLl/u/k9/4go1n3/Guc/aTY2XB6QedzTVtE5Ac2l2cyVkeW3
         6mYkeW8VlsuVr6ZBykMaJnoPc0Q+jVuEGhtBRal6VRNSXEW4D7qA8ZNKna6/avZcgoLy
         OKHuVt1Jv0HkLzPUHccYTkpWi8u1cUcH893zUqsV5HU9fLJIFVGYdzVxV3U3N52/WWCg
         2tKvaqXZFQUuOmKFaOuFQ5KXqPHSpxLpVLwkvHMDYNHZOvUy1UGoESbu/Vq8KOYhgX0n
         /XLFU2CmYQEnQPPg1TfL1vJGMgYjTlx3gIQKrJoMUB2n7LD3fOeFFuG7IaCtl/3csKs0
         1y5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192247; x=1796797047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=Ag4Xz8VgWaJHv6lwpE2AlrjYxYnhKon91gmsfK5YgEsg4GeJUbinHWxQKFNQyMbeuK
         70lzqn+q9BzEyNIPFKJ4uNFDP69wCv0c0R1D+qBwl86Fl46f+Q18VHZNrEl+h9JW5YBI
         LY9YkJtop9a+LGAXkyjy2MwtIicGgG6gzww3kzU2dOGa9DZijJEzwXZoWrJENXE/+Fe2
         kdYE6VvMkfZ0pCwlG/cWS+LaEP/SmCZa17Y6SwD/ZW5YPmlEGD7jGsrVwH0t8RWdfFIg
         48eze9ccRKvfz9vO5Oe5YiNzkcJnNYFtAOmdvG4rfJ44hW5p8THJwLSzNG398HO1yZop
         E7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192247; x=1796797047;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=FnrXKSKp4aveIqnXu/TzuZjVy9t1Y+wwCAyqoP0HDMZVty8SpSWguAoGynzRcSm+FD
         f9urQe2xhiqZdM6BQ+2fysVtUCe30lxBBEcuAwAxcSCNGEwpj+ZTqKvEhBAcLfwXhk84
         giGDs+hQqSAGYNmPKe9R7kdhzetyDfZ57re9CHo5ZRXRdGq3DSAxGcSjAEV3B1EwTwad
         d/caSoiuiuB2C5QDj+B3kMRjZCK37osWhly+05aL0SIh0Mman9mOvlBdqOs/p7Gy5kt7
         5XxDD9M75HqTTuOuzxtDVduLQW3sdRLP/12QKtodF4XM3H0l/1+LxM5mQsfi1qF/djTk
         9SVg==
X-Forwarded-Encrypted: i=1; AL+hErHJ2JWn7BWce1mI4VDnWs3T3YxrhAoIkJRZ82HhiD1SDZE28Naetqb8wM7szyGF22P0a7qDQZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8un2d0UJei+2o0nJzvkiQgaf3gelgOxU/XGbWtWlGPHc45Nc8h
	bX4DiOVHDQ/KntjN3ybXwNDbSYVsnf1T6uxQPX6Yx4M3rYw0fHinboLbQHtePZz1+HkhD+3JxoH
	9qzTXzQ3dDiIKZcfG9JC2aYP1c3mKNzI=
X-Gm-Gg: AZFdTZdwk8aVUGxE9BVdS2lMlv8DcY6h/6AnICgZ2XGSzExa+6dOgAP0UqOj9WmweQo
	eOqn21VkxbTTwh4Vc1cyNehs0ivtdMhjuEqDJl/OZuB6AMpWTjCmHsnVxAmqjARTGkIMOvWt8MR
	7Lga+bMLw7lma453gVvVgtPm0O/pAtcq8EJ+MMEJMKUYKQ63rwJTpBK3fvehZnw6bDDwEE21Rlr
	4jhb4CfSrYHpy3H5fh2KTAAecxxS8l3j5PGtFYWamGWnOLJGSp+w9do4OokMDrUogqOu4VKDQeX
	kMJ+Lt+ZOVJCYxLv82gvo08ZndeFXbVN9z417woMls+A0KBCAFW60Zc/t5V4h6h4RCZ8uCYeTZr
	mREj/tZQipavavEGrwbi2IMvRVm48yISLqbR8O2wiPXw5c07frdUYZayb90Mep1+rjWEH+w==
X-Received: by 2002:a05:6402:c70c:20b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6ba583e902emr17392806a12.30.1796192246673; Tue, 01 Dec 2026
 22:17:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130050729.893-3-juanagusnicco@gmail.com> <179610295315.3146.15580051983330492569@kernel.org>
In-Reply-To: <179610295315.3146.15580051983330492569@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 01:17:14 -0500
X-Gm-Features: Aa3M54p6kYXuJ2e_mkXYw3TW8dNAJe_qSgbQqTwWE4nxKF3LjnS7-1TBYKOaLfQ
Message-ID: <CACQ4AchvFKU4X0_VOeYSdUEKwLFa0Gvu1QNKw6OUDOFKuFOZdQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind
 conflict check
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org, 
	alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org, 
	xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [High] The fix covers UDP but not L2TP-over-IPv6, which has the same
> bug.
Duplicate of the one raised on patch 1. Preexisting issue.

> - [Medium] The commit message presents the cross-user takeover as closed,
> but the same victim sequence still allows an equivalent takeover=E2=80=A6

Addressed in note 2 of this patch:

"- connect() also narrows the local address of a wildcard-bound
  socket, which opens the same window through the address. It is not
  fixed here: connect() moves the socket to the secondary hash slot of
  the narrowed address, so a specific-address bind on a busy port never
  scans it. Closing that needs either a full scan on every bind or no
  rehash on connect, which slows down binds or lookups on busy ports,
  so I leave it for a separate patch."


> - [Medium] The patch changed udp_sk_reuseport_match() to compare dif2 =3D
> udp_bound_dev_if(sk2), the device bind() reserved, which is 0 for a=E2=80=
=A6

This only happens on top of the case documented on note 2 and does
not add anything. Severity is none.

> - [Medium] udp_bound_dev_if() reads another socket's SOCK_CONNECT_DEV
> flag, then its sk_bound_dev_if, then the flag again, without that=E2=80=
=A6

Addressed in note 1 of this patch, though the window is wider than
"within two loads" says.

The case in the commit message cannot race: connect() of a
wildcard-bound socket rehashes it under hslot->lock, which the bind
scan holds, so the device cannot be set and cleared during the scan.
What is left is a connect() that fails and rolls back, and a socket
bound to a specific address.
