Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797671811;
	b=rWYSFcK87KKmtx+3dTRdVeSbabXXC6ujeR2kvK8s8jC4DsF7+7vOvDJppqh4vClD1amv
	 pZ5OHKoJCwqIGXXS23lPVws1nWVBvGEZzYErzmF6oj0A71NVpe4TDqSFfpdjp1xxSzzan
	 0pgFczTDYfDQzL09j8dqOElcmF+UQK3JJ7CjXHFluWqRiKHTWuP/KM5HGWWDjtuiumUCB
	 VgT6Ko94acx+YikeDg68lq6uyb8JTSkxPsfBfxW0QfuSTE5puHexdef1jjmZqZhAlGg8B
	 4aXEIHLNnFT1GCctYhKxPRrSy98layVFkQhWu6tRYsCwbjj86gail67avR7khLwEENQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
	b=3pEwRkLnmrA+VKVza1LZG2tKcK3s+1pHs9urh8E0oJGvGZnVZ/mFdgEks8j+8ahe2YOz
	 3uYGfqPsp/Jq14vERPeUvEuTnwSchaKMp9DJ/USLtOQQiYVXDXtYb/FdzWGaw9HdXRWq1
	 ap6q+cwr24Zhk/Oh/ClUo3ixjzd3I3Uno4zfggXBxIIqadw+SGoPMsa5cjzlNmJPmy2tL
	 ltJKRuc3JdNYhdv13KzK/6H5O9s4R2ZLeoP3xdpT67YQYrB0dvnVu8GO/2YEjXLnZO6X+
	 P32PFvz1o3594Y0kywtrmvL8KudY96B7NEJ4YSQpCkGGC02fo2Cok6v+IQQMtCINrvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6;
	arc=fail smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9536606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9536606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681da5a9799so73762d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671810; cv=none;
        d=google.com; s=arc-20260327;
        b=kSpidMrl9AFYSg5PZbInHiZHLwl9XFrrjAd/uoNiluTFmfYnsP6HbtUn6DGfKfumqL
         ZUCkRp/4Xum1Vruy5CWozQzigcnxrEMOah+8ojZ0aJOLHQAx6Ch3LlFCujgsbni/t/Pi
         sF0Rhsr3bDlo6q0m+xcsZzKgF+x/9wpP02MYFbOyl9lFmFlInW3keLbw9QrV0nOOqdoz
         ZUenAxuc7pu9StHPvvOUBiuKmg95304zylncEzPJCF0eg9SUwhn4PMDnEnJC9E4uCP71
         UACg5INe9pXuR2jInvrImw95A9bHFeDDW3CVB8LpEYxCY1riReHmFC3poiKiwm0Ugf0k
         6Z/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        fh=fwZ63DcsRQE7KAd9obkuxJcZLkUudOJRHWItI5/dWUo=;
        b=L2d3nh+bwyF47/6feZ0N6LejBzrBR+umsZNb2ZVQaVoF+mM6DzPFbkEaXYIE/g8eBl
         xtFoHwUkZ1n3f9x3wWmARUh3bIZVnl2W3stAvFWDqBu8jYxgYziIWzaeQwC1rE0besUk
         ykxcHD7+I2yQXnD7+IBCdv9xarzuSokYViCsT1IpBOahpYuN2TpXDj/hjN5oNZEZLjeQ
         Jwer2qouEkf41XnIecKP4c3/vsw/VBTNiSCJ5WdZha6oO1U0SIb4a0Lj44uCPVwk71YX
         QI3GTIFLlbNJACL1QHuN0m6p8zXLiyXv82DGWyfXIkLJgRN4Mm9z2s/txmPDXVv+Y3+W
         5UKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671810; x=1798276610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=nbB8qQB6epkEDkyRhjDtKr2SPL3naG5D50tjiHHoFNkx98gLMPZPwsm93+I18JfoI7
         Rkv0E0otYGlQE8M6M4IHZJJLAS6mBi87PSyUqbXdc0IU3BLxoPSxiKdQkdCg/8I+2Dg7
         E9JsMBbmdUBiPkqnCir4O5U5BlZXkOvroHTXP40oOJEzYcbxVdQ/iqR7HdUxowRPu2Mg
         WVvjkMse3Y04azvLxWQl4s/j2atVdtax1zGxa9kuOzRROQklyHxQJx1ZssJF4Nml7hC9
         EQG4QyC8wCnF22XiTYdyrfknV/wYArm5NYgTkC02ycwwHD/sa28eE80wjcQI+u3ZwxOI
         9tbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671810; x=1798276610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=Qnq9281bCYHVsZoJFgK7xQmyLjfA+eomqCKpRIKEZtezknMYv7CLJmLFNqj1+uwtVh
         3rmHIaRhqGdLq7GvQJkwXQmXska2yQwd9piVQnM8FDL3sfUbNGfj/T3M6kVpfXsh32AF
         tnaVpNc+XfqAQt/LNDehm3kQI0BYonHO1u0qPIwOiC7qrrpxr0P2rI//gbZzRtc0qRgh
         Pv2dyS2d3rBzUsosSncZPu66U+VF+PWtkJeRXNSF4VCABEgyJVqe+NDnduzyVBWDuGQK
         8p7OxoUwxvmoFcvQ89WBR8rXbB31l3SlF1BhqsS7SfomZDrCfUfiV24p6Ha7dN70EwUB
         ICuw==
X-Forwarded-Encrypted: i=1; AL+hErFzEl8otiaWqn612Sldb0P0C5UDAQslYByRhl4kvaXCdfYp2ScX7n8hlLTahGGOdlbsnJwnXUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT21wTQxZiRoFC5B44zQnygST7GipXKd/BhJR1SSV4/lxEbvnI
	kxpntGiTGPAkKft2cSrQZ07fQ+KGeicdJLBPwOlsECA6ZZwtebccxdqLgC4n59kBYz4Y+5j0+md
	UYbJ4OZEIB6cU5fPmlIoGjXaFVRIqzLg=
X-Gm-Gg: AZFdTZeHi1bZ9bUTIWCqS4nJYHCv4WHxtkwTgW00cjTuPRT38MZ+dHxwUj/ozOlON1Y
	A4Hpph8eI2Nq6K4mAj6hD6lxtJtUE5OdAicyu+M/i1fLxP0fqe2HOTmo5S9ew6VbI6eQBbe5I9O
	88bA2AucXZIePQUllzDhwb+EVT8ROg73mdhWjJ3aIxZ2GyDiEldD8Tw+24jIheEMwGH3jx1nXMa
	7O8HSUJa60n4RpdgxUMofeOjNOkrKaF8u7qUaNv5RGXXK+FTEkn4m5QYgCnOSYHee9h3DWN9vTA
	N95MkQbsIR4PfhqpHjulfDRpdobsvo6EsJnUlrr4LRbX781Ypj+kBPpexQCvqGyEEpcAya1jnHu
	sHliKEvRDYRG3XDWN6WZuoaIEbiANt7adXwbaBP9djYSim4Yjq5eBxr5EMRM=
X-Received: by 2002:a05:690c:7107:b0:8b8:e833:e7 with SMTP id
 00721157ae682-8b8e833032emr2597897b3.53.1797671809532; Sat, 19 Dec 2026
 01:16:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
In-Reply-To: <179766869808.382735.6722072224640598624@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:36 +0800
X-Gm-Features: Aa3M54rzGZhCpUDXSlteDEYOdaj-en2Jsi4F4G9tFJMMNa8fUKaLj-HbqjtVD2s
Message-ID: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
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
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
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
