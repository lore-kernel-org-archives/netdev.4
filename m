Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797812267;
	b=Xw4BIno/WVpJxgcdXGa1r+sLvaO26nQTEIHfz0QBSyUI1o1O6T3rZeWFOm2vxpsJhvA1
	 0SzeAMswCS000B6xWxHc7pwlHDd2+XQVpm1hFcZKaKrn1zaqjjOg4guIqo6gyFCIPr2ux
	 b6jARHUAQju9TBACOwSSqBh2wgHSUjw9aaTsW1N7t8BzTL1V4UY3qGv4CvAZYSTdX3JcQ
	 37EZeXUc6tBvyao5RXfuf1QHmLHI1vQ1ROyShRiWA7z2xvjMzkNpANzgtGaqWHreSwi1j
	 w3nzqTcO+Dk9w5zebRAMiPlJ94ecxuAnH31CbguZakO51+co79vo1nSTEVJOo0sT4fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
	b=Dktri1WW9JDHmMwqEg7pQ2xOPYc1qTqXCDKaAZ9R8YUS6EO2oRZG10ufQp74wfa9s7Kk
	 MDXNJvee0t1M5sooY5/TFULNCdlDYcmBU5GTGNJ8npx7ZhiNyUJ+GdgzHv6CTJuAkpJJO
	 cSahEsG8uz55qE2D2k0KGsUOuwW2zdMR7Dbea/y60tBPnqt9jWFW5OY7i+FuW1iC49iFa
	 n6V/Pl95MDfjyrnC74S+ZIlhNRXUzuiIPRaPt/CIkwDbwSfq+N+5IJcdtjoasTMOiOW1l
	 wBWQqvN3h2gheAuK8gA+iznEz0K0/nBUyCcz4GYpeFq6hsfQ020Pz61sjL+hvJ1ts2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DADF606A32F
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DADF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c178so39655231cf.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797812266; cv=none;
        d=google.com; s=arc-20260327;
        b=b3nHfK2bc33dtrIf2xKz/UFJ/ZiQXEXj7NeJQYg0J0Ob0aGRoD5d6VMWddpdymgCKl
         8QqUP7nkvhQJUxjYDUFV/soulmD3V0YSopq5TWSpz+3SxpdZLbOwwpW6x4C4ldwUrXol
         NE5kZb0mQKJSG41+/6XED+Ar/Fcqt+DjogVru8qXerWteX8tDm09kmzkx8cchO0w3+dy
         JZshzKyHsVYjQhj/0kZCtf47vqPvsHaH5Bx2CUePhvyTKF3QToc3Su5Z5YYHkpN/yN/x
         jQr4a5mtqciLpbvLL7rnj/w39NZK5dfqcrYUtEdzrM3TJcnkUMP81JveQcwBn4dfEYBx
         cnMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        fh=XJHMEKBE0J0vRWbZOi7kVaMdGg+9j6M/3xwKfp2i6Iw=;
        b=mhBDfc/CvPVcFktk3oRkl+jl5x7WhfeykYQc+m+C/gVskF0+sMu+Lg/eaUXyLbkXhc
         l2tlVurh+f89dPL5gnuhCKdXdmJDfSYiqLDRDY6z4EBmQiARo1EKdDQdcqEFPn0JDpYF
         SHGszRWVqYYYSjqE0nDg9wBem2LYa1yGncThRE2ZE37JxCPOWcEHvVvBYfJTNwyo/8m0
         DVd+VpVNJRno0vEv4QzzPxDbNj2/KV5rVn0mg/aOwE22JDl58HPtJ4bzdDY8kjoOPR2+
         XsQcKmWGPIKyuxn4KwAF+OYHfbVECUKOwNG7hNY2skkhxqUYZQLeEngZaTiwi5Nlwddx
         81xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812266; x=1798417066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=UpNZhjtTsSsBLXqnUUamK6XITn+WpwCwqPdGhCLoObTGBztrl2WTNBmOA436I1Hpop
         zXUU8ft+z47RroJtS6E8qRc+oMevLhWsBdR1aTnZBIWl5Os/TbDOGMn3wJjR5f1oppyQ
         XINzszZhQWIQ6JDaSu1Ow4F9ZK/zgYAiT0S+mgCnDlqkZ9OnYtjnCb5Jj8eFDQVwJKw8
         GYGjBfYCIKA0BmSMfSr9SQpBX7bTREWS3Fpo3k4Yoa93IpFNCzVBLumwPJPWuSI0SKjV
         nndDjgHJj0SWs5uGmxqFY9T8meYJXXcpxoinCkEVmnqqfPhSSWiH3Vn1HnTDNIpuDXPZ
         87oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812266; x=1798417066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=AfxdzdUwWe/uhgLqBmy8AMnnw83H5nyNM5co3Y+upnUL3u/IexQ8yA5A8KlPKJy2RC
         YJ8y7KPOnxEZadBL5sFcn0wnE0Am0gfBiOEPLjoOlEgD/U01dVXS0tCuJ9rxqwC4xB0X
         BJ+lmI5CBiJyyVHTNgEoTJw3queR9p9cME9/DDlL0gpH/M6E2UOLZj2+EQfNh7+wsqXM
         jXhG+ZEHHLmVQqSq6d8z3n90sIvXcMiWAqNYKwE5cgGHu++8sJ6447v4b6m/fmGYdbKn
         VfZGSX5ekMA4A274ThUtqGjMG3lBiwkE9UnkM65TwBaYqMyyB891f8m11hsW4WDT/XFb
         BWzg==
X-Forwarded-Encrypted: i=1; AL+hErHkIr/5IoEp+8nIq8OX8Cbppqtnd6oWhOI3QZQAuQrRu5dmBOpb+8/qvDcgL39MAXSdrZ7dykg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/wcuRg0yubfrxe+k0P088nLmCIxmd+LolAk8H2K4QHFnl8wJK
	Q09mQ/XetflxHwn+GSBxVsmoP7BUkpUz4skT3nE40ORMtLH5c13lqhRQl0iO9yZnegOzABozg3e
	NH3okqMTisM6idpZ7liqvdjzCci9tSds=
X-Gm-Gg: AZFdTZeWM02xpcs7bma04YkfFgKlzG1i2DPp9qynh3PF70ssIDrYkGs/XBAuDavTjV/
	YCA1e3lQ2jWG+wgWSLhxmD+Y38GhKluaQMbWqw19dtRhHcOB2LqX5AOUI0P6K6KUC0q4Aw6VHgV
	y7J53cyIdDwOA8pFBQnacR4+R7GWaTWW3i1IoZeRSQulz0ZE6C9AZmmp87DHa5YIB7EyOfFQPP6
	QtJAgdePvimEPCpkXPME1kH1Kh0UsO8Tiz2g2VdlSn+gwkbFLLZ9MlkNAUa8+uUaElIaVCu3NWC
	kKLxwXExD0HMhimEDRWeG4XdqP0Wb/mZ81gDRkocwauoC4a0rRM4MHNLmwzVXT5ijm7Pe1XuiDD
	QlBFWLJpzv2BYLzAQP+gofHvE6tCSjCsYloXFtEsF8E6JJ/DdmsGjY09S9FCURaeB7UatWIVPqM
	v+WhUbxm1e2Dv6wGvF2DU/JreyTQCtJCXNpAWWzakx9AUiLininQs8ClSp
X-Received: by 2002:ac8:5a48:0:b0:560:360d:203 with SMTP id
 d75a77b69052e-5606a51150cmr99635461cf.13.1797812266087; Sun, 20 Dec 2026
 16:17:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213211121.1036527-1-austin.linux@gmail.com> <20261219123920.03e7d343@kernel.org>
In-Reply-To: <20261219123920.03e7d343@kernel.org>
From: Austin Schuh <austin.linux@gmail.com>
Date: Sun, 20 Dec 2026 16:17:35 -0800
X-Gm-Features: Aa3M54rfYGDWyX6VRjPsf4a-jEABu1MSJU_pN8JFP_gtQMdvUKkCDPFqjj0oQaw
Message-ID: <CABsbf=Gb7D+13jYRTP3y323t=QNJ-AW8Cb58-awVoU9CvjU3fw@mail.gmail.com>
Subject: Re: [PATCH net 0/9] sctp: fix abandoned messages, late fragments and
 partial delivery
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Long <lucien.xin@gmail.com>, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:39=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Sun, 13 Dec 2026 13:11:12 -0800 Austin Schuh wrote:
> > This series fixes six problems in the SCTP data path, found while worki=
ng
> > on our userspace SCTP message bridge application, which uses PR-SCTP,
> > and adds selftests that reproduce each of them on an unmodified kernel.
>
> I'm going to assume without looking that at least one of the sashiko
> complaints is valid here since this is a v1

A couple were, for sure.  It took some time to process the results.
Everything should be addressed in v2 which I just sent out.  (I had
done a couple of rounds of local sashiko first and again before
sending v2 out, so it was close)
