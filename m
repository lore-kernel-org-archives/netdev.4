Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671879;
	b=zk+WJD1sSlyLxc3SrI7iYxlIOZunPrwAjCjEzI41pgWn/mtOm9ItqHkjZMFjxZrSqJru
	 OIXhyEk4oYYqiXyKRw4D7ydzxx8LuWHMcd4z+bdRdmhyYwtW/c6oWRP59uzKE2ERv82EV
	 lDd1+qc66vUrAw6YCaQFtgsCqaGlougu0R32x/MBkb683lh6yAUGYztB9VUrSTuXjFUF2
	 g5+/CrbCKyslRhmFJrOeuX7wLP1GKA2dBHjPzZK5hBk1Sy6HU7j/vd9SWXWwLvD8i8Snt
	 nt1yu42D/dIAJJ6NZ6tp9qZcLLAHdMs4gLB09sbPGI1sP3+tiVGu2W9yMncySadJOHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
	b=QANkKOSPMBtXdRhda5zIddyZEMY3822cpIe6SjfJi4Ip+4Bk9K6/Km8gHouGldiKzyl0
	 9Eg1Q0MWZGY1Jn83JpUlmbQiEzqyUCR3RfClBeGCi1uCiLVZBvVPncLs+vEvRS4F1D+/y
	 NhRJFIw5QGWIkrymI4BtJtlgzxbChusLB2ZZLCuE6Ohc3S5aDXcCiDa3ZLR+mScpaoQGD
	 9DXvu51CuNhx7IzOL1nvJtPkpQZUvYMc+7Pa1iyiML+0sjQewiMuwhDh4SNiwIgb3dtx7
	 Z4nm3q8LeKuU0LOoTyRQjk9dNQjx8tTwQhqKLCATJ9Ny3zBxrpreSFfasINx3p3Cwkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755C5606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiKLt3sg
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d4cc6a9bso200788d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671878; cv=none;
        d=google.com; s=arc-20260327;
        b=fjZCAA5RIVam4wHnuLvWn49i5c09swT6T39xO7Sdg3EAJlc0jALKuwwriZKu8R4XE/
         hR/ks+gqHWo4cWyCuEkw0gk5ulRlMyPGyhW3XD1m+SgQHGboDaPA8TOGJw15vf6LjPfE
         v3LH3Dq7oFdHHRoUol/dzuIJPRfQA1rqIwCOQRydDwA6qinR3u3WN1KhsSJYcYrDzdZq
         alyoYQMzfeT/rIeSVNNvd5s1A5HV3IKVfJsegZbQg02HEnrHSdbvPpjZ9O0YtGwhgxlm
         ddlt23dmkbBbRNwK+0TYHW7oQZD8yuOjWa787kAuyRa6MnzoOvpDWqVedlE/Yqvf/ymY
         xl+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        fh=G/Oe8BUeUIzEIKSQO3nus0ef9/Hnk9BZWZHbX0pf2UM=;
        b=WyUmb1EFcTBmlcP0TUsg8BzRND4i05N6lay8sFZfsN5vts7CedKifyh+QPA0y1QNDs
         CQeKRwUZwHLs73v96Un4xZ8q5jSl+RGDidHv5Kv6ZwkTbUFjo7jbYhIxAOw2/lMhhFSC
         fYfHC0S8qQuccgwBnCqmUiG53PPczKiqF5SMvcQK1fkA5ttKDo1WjmuCDNn5siDhe1nK
         EL+91bDCbIT2le9cEAOhtANF7gr7rLQYqXxDKL4upocDt3Gp454Ihlxlkfv/B8swu+48
         PFWbwiSEn+PrdOa+Gz5cDzZj3D3y5c0Gt+jLCOFbZcUloY735BEyciLREjgedOS3QCQS
         DFXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671878; x=1798276678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=RiKLt3sgX4yepAB5jxD1cRxzGkOFM6TT8UZ1uaC+hW+4mkmEooRPPHHyEBUN9hNolU
         z6znzvuM6sQJQhjMLn0lVyjwYGoVMOj0LSY/N6N3+SyAoGdCzo8NcQoKyty9bslEKZ/S
         G8ULmHYP6lIeoGGuY3Jlv4xuQzx00IW8cVJvpIkgmh9Z0ncF54/01Jm5UxhoIDFjNPkQ
         Vt4PX4vCMQlCjEk9it2+YWaxw//BsK0gJunISMjvq96XLEo6Jb5Ew8V4/4Xs5K5oUpJU
         L1ZABLT19UvRthp5FNtU20fgPkPAaJLuU+LJtX2FX/Z27+skH/nBf/CaGn5e/gp51EHl
         2K9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671878; x=1798276678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgSKm6eSKEVWq0YSLsbQcqoA3RmALfZVq1Qbhu9nMbU=;
        b=VgSXlkoebre+zEXfIgl4jZ79FuwxGvfsFaNChXq46ujosBnu0ogGCum6v1X23exJ4f
         SkYe+nzWSRYNUnRDRCXWCADMlKjHAdRkESZ6FAfZ3UK0dXIUKhBBWd1V/lvH1tEmriw2
         jIKmOJdPFEXIXk+JVrXl7pSlzGCJLYQpLRCyWmZ7o1eTigmYsgjSwHGWDurHK6CLmgDC
         XwVi/FMuIOjqFAPdNlrVtuLG0y4BiQkx8PP8B7U4Ec+qaGVvGwN0IOoywdwnB06Zuh+a
         rZEy5IIHLuOfrnOLlyXvD7bO3Xc3yUTbzqE/12AyKJ0bgcroeJUdX34Jssf9nqjQxxwR
         EFwA==
X-Forwarded-Encrypted: i=1; AL+hErGard0LIVT6qVmowP/GP7bis/RguVGPH0lTovr/8XZp0Uizr7S3f8x5z9L1Os5MxGRnzGRr2Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfzv+3ev/VEsEuE+LBbNHIfSqt9K/z68S7h80vjkMMu6PdqcT8
	OyYeTJlu6xHL8ZIYAirl6IiVPP44MMsPCBVg9q0r1r9+IK2mZx7NpTam1yT/98zdR3kLxaxauoF
	7OpPiS/+UBSRrZZ96z9jclLBoQh2xAcs=
X-Gm-Gg: AZFdTZfv6pjkDV83OjgDpPd+VC3NEQgRdEtx1SOtHnzglHdM2Jg+g7V+V4dnoB+WNjT
	n1EvtGyOftKb1AsSZTp50qf1oPdBoYb2kHJCC6MVAQEf2aS1lVxYWLSjMBKiFf2BKVQvBF1R9aw
	TQuDIKGTA7GYrAJyy2GRG8Z4RASFfFyVj6kgVyuTMfZ8vaUDvCFE/FCJiGcxANPMuMUr7trjTlH
	G5LnIjLQ+NrtpAPDYc+ryZ/ATBiJGdW2ndvMvI1M7moqpEdlRaAj/xhMA2SbcyJYA8ecZWr2hit
	GBkmU0uzsOZXm8bRUyG6OsqsmUGJBmnY1gSnaW6c4Qs29lKpm/GQk8B6OQzKfyr5dc/8YOi6AmO
	BWBPxNiHMQ7vENdXXBUQgoxI37BBIqt2N+9gaba2vgJ/QFM/kDJHgoWmvTII=
X-Received: by 2002:a05:690c:60c5:b0:8b7:ef86:ce09 with SMTP id
 00721157ae682-8b8e4dee354mr3781237b3.32.1797671878547; Sat, 19 Dec 2026
 01:17:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
In-Reply-To: <179765524472.382735.10746955999223823198@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:45 +0800
X-Gm-Features: Aa3M54oz4L5cYQm1s55FLSMNAnbJpLzHHc4WcPNmeCQlYQvtn9meQzHoYtLPBrQ
Message-ID: <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
Subject: Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
To: netdev-bot+sinfo@kernel.org
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
