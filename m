Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406356;
	b=CpGN2I1IkhMQjpwTf9A/f34kiFyh6uB0u4p2/zKkDZrO2m6CxiO7DqNVriNojz/nxFbM
	 q3NL2d7tkjPcxOHmoiafSBEvq9xNbqS9kRRvgYE32VULE88HmnRNu5YfFfmQpTtQ+Q2xR
	 A7DES96p+dSfEgsVkCfgGK5OB69uN35jAPsmfjB1NA0v3pNlKk9UyM3a1ObcpT/7VvRWX
	 77AiPeETK/y5SKrT0Aj43iol6716DWoGkebgribJ9tpSwRVgvo1krIDI+cBmWukfir+jY
	 95n5cP2OphvwSyWNGkPXC6PGyquWCXa8zxDnSf+x8M4USmJos3dnTHsQ1aWpYO6Zdbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
	b=pMwdM74jLz3Yovk8Ol3UibIP8xZytzdRLq67eCp3Ar+clzyYR6JFy8/HGFv0yVMTv4m/
	 TNmJZpHblX2Y1si9KBNsPRdgK3AbhntxGBmjIUyhTZUYDHeTRlABeN+8q64UrdF1IfdMq
	 VL+uuYIG50DgyHFSLGviFOo2Qpfh+TFhk0U+rHIhf4GMVCYrG9T5GG2F0V93Vu3sFYVIg
	 hWsgy39RCmPHwDCQobOJfPA1DfEBR8syhvoJ0HjbNQ+MxLDNGZHY7iGwhpEi11L4EYVjM
	 b77vwic9oh0VOBUZzPVQqEzZGCy9ZvVFepxBA7ADlE4WonKHFmNOQYcxXyd3XjldF5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hoqD/NZz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E63606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hoqD/NZz
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1562495c88.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406355; cv=none;
        d=google.com; s=arc-20260327;
        b=YNSjXn+2EuTcA3/dW31G2pga1HhnxbzSJMauhh+HNaTxkZQ7zH0PspTIkS51fjr5xr
         Ww6jyTEqSdty/QGCzFPhfi1M9U1EloqdgxPp80hQM0MC2eP9ZRtfONfjWsjnIQn6rIk4
         Rk3mBKRD8iyOPEHMQaa8oTpgQ2OEQ/N/YxVtoV5rn0/CrZh/j8l0ugu/gX1SM5IKPWHM
         fXmlNlq8vUbr7H2E5tjF7MV5xwF1QGudIy7X6i6VfM3dEwNVOFY1kLtCZfLxzY66RLgN
         +BwrXnfjkM6mSRaqWNCwkT7fMo3Z82SZMMXe/Qlrj+3rwJzutpdEr0hT/Baq0NP09F+8
         odEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        fh=syUUkKRWsbKgPDEOiIXARVlLhjZTOxLDimdgPj+eF8k=;
        b=Yb+orczT7PIVF+/MnZzynp5vE3GqfL7+dXyf7/+Y09pBzw8qJOdufHYwZNd5cf1XRP
         QVSZKtS3CCukrgXwJqdHE5krKDbRBC96CN2ajMRbh0TIF59egFv8c6pL+h+B4AmnEuL4
         m+BLBbeQJJtUNSrFh5/XkdJhVYv1pAw4IDVpUM6dK/BCX656eZIMeHOT1ayx/VfkVavM
         56zOsbWUcFkMvevM2LTYJkI2RgZlKUPxiL0E7Fy7Lrf3SnKJZqKLPYBHUKruieE7fHw5
         cXYw3wNQVlqWNcjT+LrTfHZTSKnDw7ROMJgTYMreyrVrf0oFGQVV6H4FI3iNs40MmYBO
         Oc8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406355; x=1798011155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=hoqD/NZz2yFTXJ8Yfwq4GgT0s7YFPc/USZ2885mCAwhF/z3I0/SbL4YeqC7rqBO+76
         Q4ENz7Nh9GQRCGnP8twGhMdVJskAq+lN0lLUCJFxeUWVnp3HEgFbchlTJ3Alv59Dcgrh
         uVQkvPn1L5xcvC91iJwDaI1HHqb/d0urocUTvtO//GNNhd6z6Pm/NLmysKB2Bfi81tvw
         DJBljgSMITx9QPd84EUhTOFZCTFH5dqjnQyBVpx8cpcZGnNYi32KWwKAjbfW2HllE/xt
         jSHpz81Dcb8I3NTi79QkA6rJiyXQpZRAyKecpHC9qm/l05aYEZWJItJc3Wd2aJ5niDXO
         tyRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406355; x=1798011155;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=tm+Jhaa0LNMRSX4e7lafSmrwOMd1tdoNwMGpwR+/LnUXSQv/CZylVcJz4mjxMNfq+t
         qMq7kH3ulH3eaYsNKYa323c72/LRWgfSznVrrCwHDtbbBA3YLArGoXZOQKf0Ipew3njH
         asC4uXXroLvjmuJyuZ8WR7P4jtHUoFnEG50PbflUV/QI25iBlHKF+1DgQ6vaqzHn63T6
         q/j2koqhuh/FD28L1PmcmYs0NlpqjCGSHe0ZAU5Kiy5KzdGChLt7KeEZeeUK1cl8+8dI
         YM/Aa6qi6OCp5Jp275YSDn0leNR7TW6gohWGakVl+E90Ii7fKhtER4OkoZyusAJ+6bWJ
         rdyA==
X-Forwarded-Encrypted: i=1; AL+hErHROGjDTisB5Br+OVX4GbHEmBkcy2WSsnLWfQ40OPXHP5EoGI+vnDN1QdzgU4df5s3Le/8Q7Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGucQxVBI3qsA945zYk7bpqz4uRjYXPdbJLK+u4jB+mSUrStds2
	m4tujibVGFuRNpqmrPWHp5YGQ2UjQWPWTHWuyWDpcEgezrjvo7chdyfOJr6AWayjhYbtw5rU/Cw
	NhgB3KxB8qRq3XV1xoUhmkWWQPeobmN6BWt8b7spW
X-Gm-Gg: AZFdTZdc6UDL69KFwxLQMcE62jQJW7B5aGCAN0DAUyHYewXSghE5IhKnFoTQmZTYa+o
	YYXXbg5p8X7CaGTt+t862de3siBhBoEN8dJwLiz8Lbc1PRmkyPWbMLxNJmnZ3N8t1tYzNPaxFv7
	/OxyRHkXshL2Rv3BlVJUKrxBXd67FQjC3k53F2UC99Zusfzl90T6qTpQu1gzBRJ4rB1qMeI6Up9
	xC2/yhv8IdmJzflewS1KiraUts+PwA0w3EwjB4+wECcEDnPYHANruoPR4jvAEDYewv1exu4ezEB
	0ubBO4bNshtJ9HIqB2wAm4q/mOVNqu/9acKdOdupKaGLWqkaCdVvizw29+D/fkVXajHbBEMQ8+4
	FVUE4XalLC6yBZPMSf+q2w88OrNk6hsXrf3QtYU9l0M+kRraFuOR1/FLHIQxFTL1JOIaa7ORdDq
	1GpRgkentTDAMmT1gTryfy87sdc5ppuOQd45Tw4U6kNqr4UCeIAgDv+81dDZP42WcXBXAZahqfA
	Sds+ep0UOx1h6pZue/dmjGBYVmi
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1fd3:dece with SMTP id
 a92af1059eb24-1b857c0654dmr1970430c88.7.1797406354418; Tue, 15 Dec 2026
 23:32:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
In-Reply-To: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 23:32:23 -0800
X-Gm-Features: Aa3M54r7Fi_tUZio9TQO_MTdbJbKKE9ym2pLpqmEJ6Mq7VNc-ZfSYP433kR5eG8
Message-ID: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kalash Nainwal <kalash@nexthop.ai>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai> w=
rote:
>
> On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> >
> > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > compute_score() scores a listener bound to a device higher than an
> > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() retur=
n
> > > the SO_REUSEPORT pick of the first socket that beats the current best
> >
> > This has been raised multiple times, and I have local
> > patches to address this and related issues more cleanly,
> > so let me post that.
> >
>
> Thanks Kuniyuki, I am fine with that. Could you please add me to your
> patch threads so that I can locally test your patches in our local enviro=
nment?

Sorry, I noticed that I forgot to CC you just after sending the series.

Please check this.
https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com/T=
/#t
