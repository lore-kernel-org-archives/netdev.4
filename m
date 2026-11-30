Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052160;
	b=Je2Dl7PK17tTNej8bqaZuMJ2Jtv4RX9pbC4LEkh78TKew4+K763jTJtUASnKkvp21fk4
	 qsL+l/peL2Xkv2m8qu+NhMahMfHSVhvbHYXmitXPjlDVTxlbwb9gTaV8N4+HbXXQs2BPk
	 blEzPu+QhE99h5SHws6msfITBNMh9eYtaOJGBWP+v972GKPxLVMnhEOinkP7b2LNZTY82
	 eb3orWJTTTO5JMoVex3milMNRbNOo5T3Wq9PZI9abCgoC7Mzf+AgaWojBMT9gAtjBOh9U
	 aM7Je0gIe3Z3rFTECC+3ExI5JuZhzqZNkBQ9fl8SACiKVvHzCLzia1T23LwyVnMXNBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
	b=eGlbY6ysP0FdrB7OxOXePvqGBeMScB5aWqaJARoZrg0nqM5nxizrHbuJdR/wLxfT+sLC
	 YPSBqO53mgmhEtsixjCZUHpzlV9BTlh5WBgTZ/2scGw4GzG1MEDLpgdhvA3qQtf110GCi
	 7xdXdCHZUJ5XzE9AOgsA2fBxgeZ72/MHdvSxYOshnnTCjzWAkJInLC+Dpzdf+UvdTTdpR
	 5xCHx3LxWZTNrPmRgZYxAWhJcjuuTqHV27JwwYTj9XtFUjRnL8GnzoUd2N09SmOdtBN4/
	 GoESfjfM6kJ9rg5RRsSHQdSRFhjRMsrZrKJPOf8bobTiDkFB+9b/whQKsTmGoVciqiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C43606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 15:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C43606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67be1e468a8so10115195d50.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:22:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052159; cv=none;
        d=google.com; s=arc-20260327;
        b=deh1VOlLx83N697rTraTu/VaZana0iTaAn1Zla06Zd5qP+oFKnbu7nS6lLUKtRV3/P
         xqqlP4xZEmic3DVPNIcz6ekMqRKLJHDbTUpVWVz3WyNiyybFUzY4FODIt8bNAS43n2hT
         Mmc3YfTXyJV+PKYc+GgEg5zLzgkKQcUBmVrOYRLCntXn3zVs1fxsv4ilZdXDeVglWbFQ
         WeI+WX+22civjEEMBv74HXu2z7izdeaEKfaOGe9ZmNGLbl8h7PoxBWdwdeFXLDuv+8bp
         zzOxfmp15gAEJo8JxGzDWS5oEJU4w1jab1EHmmsIZmOjFpY1aXX1/FaGeBuf+RdX2q0L
         bZMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        fh=b4ji4Augq4T7fn7+11F/eQ3Urex5J7hU/tH+6EA3kOw=;
        b=cVKYuCeMvgiKS99sV01ynFsv4WmYn3UTlVfILlENwvwWjVfcFYICcBtiORhQst+ZNo
         FChlPZwJunhkqGeNmXvDquf2GJtgtubKBGu7222iC7tI4+k8YZx3jknhvreW1PrrDL9d
         KFOe5t+UIucVpg41cG9EgsQO9p85TezqmB2zt/LQ+INVKmfzHCGQBrjP3/NPnOUEwcCX
         XfaKJAhml9sq/qtaMLK3maOF6Xnnp9uYJBhs289y1kpqg/WA7D5fXKcgJZUK9S2OAeCE
         SrAeGrLndVZKG8oS+budOGIYMEVzKu07b/DkWvpzjMeadAQZjUISkQfidfZ+P3i63Vy0
         0xZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052159; x=1796656959; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=ABBvVQP+sAHY6QLuRMmUbA9e4TD1HfkpmfrsKKQ4Buod4V/12WL6+h8BRJCGZbxCUO
         +pBn6kVRSCnb4fcQ9iU0obarJuEHVIqINaBZqRDvZqTVwIQIq2w4GclD5H8EFfNqzYOk
         QigBmofDTeY5LtimmyUP5D5Ml4USulzdRE194dXPKJdjUcGBnzDZDe56wzHCvxcQAhja
         7dfHkC1wCHXpv28Ngjtn3d5IXb5RPusmlwgTCa0Vfu1e88dmXwgEYLnSZ1U3WcUqtuOT
         QCNSSVMiQOQmPoGbO7yWtsd49QDn75NY7Jz36X16+9EkEXTmN6a7jjShFkKLFBuER4l7
         nhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052159; x=1796656959;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=Obkhtt9va9K88VXAQ15lQYZfoqMzklaE4zQTxMsaIyBJAlRRD4/IGhhy1X3cQCh8rn
         SyjRX8PtK8jg+9h7kbYSJbJhrmyCUx+pYXUMUw+W3Nk969tVxpi4MCCzRrIyOXvARK98
         vFcNNy4PaFo9hNHFvkqAyTXmTwN2gItkpLqv0Cf46U8Vb5cG6MalSBo8vwfkJG4+Ml/y
         O3P5FxrlZAadLStHRysWWee2e7/v2YE262RFKrTtghpCtDNSswCFWXBCfSu7oBXlFPDo
         y5a/Gb9MAWUeiSjzRGkButqnR89K1exS8DEHooiyVSVdx2Fy843difN1j/5h6HLnBqjX
         tXqQ==
X-Gm-Message-State: APuU4Z8VYvodjlyK99Ngne0eYQIT9csVM8Lgmzu5nrhgDN7hM/ehZSuG
	QsPD9eZT6jbDGumUwlXW93oliFpHECEgo32/mYsWzqWWSn8AtDqzGzsfNfq7k9kAFHlD6rSsQLA
	RMQ/uYRllaGEacbOlC3UD14h9HzWS4OA9mg==
X-Gm-Gg: AZFdTZe1e1TOTS7vQygEQ/9uBCFzl5wGICYF2YKAt8zw76FAn9tNx/PVEYlNqV0xLUR
	Td0E5No3un8NBFMhM27GyE4rny6KWBys8ZF/G+kF+UGzZDAf58ax6ja7LzkwVHN4AvslePRf8Cr
	BiZOLM9NFay8VYCdXHNEW62Ip35yKuKU3Lx4svWGFfAZKLT8IhH8jKB0b8jA3cGgq974Bajwq1A
	rzTVpTRJicawmhVM2NaciDUIf7pzVCTxS2aanH2wHd/XbSH23zbHysh7JfGgMqfP58LpjvxWBwI
	EqCk1PoGiRgbVKA3EyR3dHPk88wsrOY9zSZFeuaH6cyN0YdXNcc5Nbr5IBoQMFz7sza6gQQr/60
	9Umfa9I3VqqGSsqbS+z3eeo7453LzWJLNCMHN+YMDy2eNHAp5B1NlUhnWM+jyj+5htO/q
X-Received: by 2002:a05:690e:4148:b0:67d:b472:88a8 with SMTP id
 956f58d0204a3-67df4451913mr15364748d50.82.1796052159115; Mon, 30 Nov 2026
 07:22:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123183818.24508-1-ertanuj96@gmail.com> <2026112418-freebee-tasting-68ba@gregkh>
 <20261125104157.265662-1-bernard.f6bvp@gmail.com> <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
In-Reply-To: <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
From: Bernard Pidoux <bernard.f6bvp@gmail.com>
Date: Mon, 30 Nov 2026 16:22:28 +0100
X-Gm-Features: Aa3M54qvhwu3mUcujMSuCDan3f0W0VXRivB-U3CpIK73Dd7Y-VM3OdBJwWc_4L8
Message-ID: <CAFAa3YAEhKBBzQxnUOhEgoWPuM1V55Y=4bXfZ2i62ApXmu=tBA@mail.gmail.com>
Subject: Re: [PATCH] net: rose: fix OOB read in CCITT facility parsing
To: netdev@vger.kernel.org
Cc: linux-hams@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tanuj,

Thank you for the answer.

One thing to know before you open the pull request: the mod-orphan
main branch has moved since your patch.
While reviewing your fix, I found two smaller bounds problems in the
same facility parsing code.
They are independent of yours, and they were merged today as pull request #96:

04f81e5 rose: test the length before the next byte in the facility loops
b4451d3 rose: count the length byte when checking the facilities length

The first one changes the loop condition in rose_parse_national() and
rose_parse_ccitt() to "len > 0 && *p != 0x00", so the byte after the
field is no longer read when nothing is left.
The second one makes rose_parse_facilities() reject facilities_len ==
packet_len, which was accepted with one byte missing.

They complement your fix and do not replace it.
The 0xC0 case of rose_parse_ccitt() still has no "len < 2 + l" check
on the current main, and your two lines still apply cleanly on top.
Please base your branch on the current main.

Once your pull request is merged, I will send it to the stable
maintainers for 6.12.y and 6.18.y together with these two commits.

73 de Bernard, F6BVP
