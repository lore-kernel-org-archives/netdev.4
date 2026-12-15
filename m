Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797320435;
	b=ddnxyOFQKJq8cB/pWV1PWTWfXH98ZRlJS6RnI3cxnmds0TFKXdhcPG7AmxRXJQtgi9/N
	 0WbTYgAtjzQCC1khqtqgckEArRz7GqCxpmyF1761sSO14HZYqUBC2lUgA8LiMu8JhSFwl
	 iuumvMYbPR29NGXXyBnlQ/wMyoTut5par03SJ/OziQM62XxFtCV3lA9AoxwDlZ+kIVpE2
	 pjKkoXeXRQYZmf3gMmdF7rlwc4lYMbTm4H40EaFesoJTPZd7Tsryek9JCJMlP0la0KNf3
	 b/ExN5BBhxmjtsHuuCBJAui6mg4QCAVzJKAaik9TzT3aPPtGiB8OmDzX5bkb/B+Z58g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UdnrPLerGammLD1fWdP13ePDx5PMHQqq/idQirD5pjI=;
	b=3psJoQIjI0YbZvAX4784yZLvTFebhFpY7GCIohBK0Sd1GNpMEfO0U4NguzdcxEfbrYIx
	 EPDUQ0a7Ct+ka6KvRsSA2JGc67tZ9z0EWftTu1tZP9I7ovMI9oFKUHyad0Z+SHCX5K4PK
	 6iw/cO1SYXvQEvFqLMYP1E9Iyh+pmj0o0y9ryuVCyduo2UoLNPNUeFHR5cbuJ14x53kMR
	 3HgCCeN6e+AVzMEdWbeadeTugDQgB0Jlsvl9n3wR8XuCty/AAFqSDS7XgnKV9n0LNeU9H
	 MNI0iJdcy8F4WniNPY8VSZ85RuHD5IN3+AsGFLDV2WlfHx4Gl2x41KEQBk1BaidRMTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUwEwKXX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C90606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUwEwKXX
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so532561c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797320434; cv=none;
        d=google.com; s=arc-20260327;
        b=KDP/JE67kkZb+ar380cEeEP3Nr3GMu3A2X2qmBz8z7c+ejGoHPInXXhLq+LWlTUEUn
         wBx+LxcEMrdWLbAZlcV8TyXSYtS4Tp7etfDpubaCsf0ahnQaq0P8FngY/Pnfq1D3zKIF
         366MUhDYUB62o3w5FvBE34D05GpMg+3aN6p/mAn8kpiM3aKRe0n8LR1Ej6rGjoac5MIE
         ZsC9yNtkPOXMyW0V/gy5JOdNx35/UPU7um7tQ2nRkEAtTDjITT8mnL3v8rQyjcAsGWgT
         jg7tY3JoOXECS3xBaTzNYedX+Mv/pJ/kHtgu2yR+ivh8GRvUAYZskjWe2t3GEH9CAKT+
         AK9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UdnrPLerGammLD1fWdP13ePDx5PMHQqq/idQirD5pjI=;
        fh=RQQHvMel6gSWhsumIhgS2jgTaL2O/DxGbSRXJYm0Ipc=;
        b=OLpS94n5YGT5Cs11lr1mZP7FR503O44qKphfjDpWgesQuzJq132oyZlv1MojodXbD7
         dqq/znUAez+q3OpzOwouBCOcc6/w7H8bJu5Hu2gpctuEcbmmCTj7HHblzDEXr/k7wLtu
         +fvp6vzh6TxypmsWAPyo23xnp5qymAyvgCMbfcj73hHB+GmaMzwBkYmzU4JgtUeyL0h9
         LDHOH9CLb3ZV3IkBaoIGyCsk8KcNmKcrRBF5ZoLl+cIz/3QeMeXyaLufk29RrKKLvGpP
         wR+SXynUxBJzNBMLXobkp5Qdz4Ki7y2M7ki1bbjv/yet3TsrvxkEcVXZI8jQXYxxHSla
         Z0Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320434; x=1797925234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdnrPLerGammLD1fWdP13ePDx5PMHQqq/idQirD5pjI=;
        b=nUwEwKXXSo0nif8M+5t3ZfGh5sApDc3iMnpMWnxntBV6xYkOzrBfAU5GkWYGQRXbbv
         AdS0gNUHNnY1oLeH9VMn2qU+C0Q7K5FJ/KgKk5DoF+9njDj1U0TgrxFMV3CsZwAeg0ZH
         WgyRfMIWfbrf5ToGVjT7L2ITc9Cp+moNaanntbire+Bem5OMI2FA5xgLY31a8e5ePLMc
         UsGpEj492mb8cJEOPQElfP35CUfXhOyYKAGGDrAwsyAbJYu7c5YcxR7s0hQ08rXnT7Ej
         GzxQQtUwL9XWCCxpCUbJagtePm55RXwpJ4+yNuDrOTKRS8Nzgr9yPRZa/2O0IjlUFwtf
         y4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320434; x=1797925234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UdnrPLerGammLD1fWdP13ePDx5PMHQqq/idQirD5pjI=;
        b=p/OEprm2jxAYZweYWAW6KovPKHQlBuIMe/xl9HgJKe7Y+EQIEhd9rbj7Tq4uXjnfr3
         VeXF7mIHCb6P0XcSPAu0+wlICFUM5/ms9zKEHJV8gBQ1xi8egugfvhNERcj3o+lwNPaX
         wgBFZWsWDeK6+OOGl8WBzhb3+Dg+w8p61/vCbD3hRUNsmhpvjvB9DFbKWaqDC8zKrhG/
         jCjcSTsiH1gaTKrXyaynXsCoMT5oIDP9jrWR6Yt8QkrIiw0KgcvN/llHi+Wix+evWBI2
         fq6+ZzZZS+aYQMRtRaZ546sC8n8M21FcV/rxP+xt7fWXoMJzuwPy6sq0zzet25bHk5wH
         V5zw==
X-Gm-Message-State: APuU4Z/DFxITjZwYjauFJHKPH3E0BGQkL0wuxaoq/JTTGmlywLRm0cDm
	0pKsPnY5jVRksk6awlTlbpK7Q69+p/VnoKMMrUDE70XQkelKDswNaAp9gsOIgpQeUYc0LgP17CJ
	QkxjPp2um7iVLbIFC3mov3BRhA1UmFSEcuHeePSr+nQ==
X-Gm-Gg: AZFdTZfwaKNfNU0icsF1YnFCahE/e7nh99TppHPQYxDw0DIaEG98jXcZxey6LIIYTlA
	DU37E7VsbnxC0jNkKVYymgk+jHvJO8qDggD+tjr/s9sksGuDEYIfXLX7gzJ0hSxW/vvZdj6v2bz
	AwoWJJBY+l/jyPslRtFHYX6t3F6SvMXppSocdMg144/8mKYXOGVgFkJiCarmyKX/BbH6Is3PqGq
	wB9Hj7aSAAWPE+1/DTwZWXgvd05PZWcNGPRQ6JpeWmqVePxk0i+Fc0jqGQDbtJoeGk5pid09hJ8
	X0C2iWi4IJQlM6SBUwNLso0vlzEnK4Hljeq+0EvvIgoErNWsHPfr8NwUZh2Ciwl02r60/eE+NPs
	0qvXyS7PCvZsqoH2UO3fd3+VM4GAqXO1iv1zT0YA2AE7QaXaJPM3ZCRnWgT4Jd8/sDEA+GD22wc
	Ddzw==
X-Received: by 2002:a05:701b:4651:10b0:1b7:743c:39bc with SMTP id
 a92af1059eb24-1b783bf5360mr1173107c88.14.1797320434178; Mon, 14 Dec 2026
 23:40:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072830.974227-1-quan.nn24022000@gmail.com> <179731990996.3294.17173285868362462768@kernel.org>
In-Reply-To: <179731990996.3294.17173285868362462768@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Tue, 15 Dec 2026 14:40:21 +0700
X-Gm-Features: Aa3M54pQT3mhbtEtg6Gw5hneBCqvkCm36PchSQB9W7lUjwy0cRoZim13fLrlX5Y
Message-ID: <CAPdv2ctqy+oiMEfGRKdz9WBA-S4T7nUWOuacC-eDEJJpYWt7XQ@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: lantiq_gswip: use the PVID of the port, not
 of the bridge
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, hauke@hauke-m.de, andrew@lunn.ch, 
	olteanv@gmail.com, daniel@makrotopia.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.

The issue was found by an LLM (Claude) during a code review of the
driver. It was not hit on a real device. The fix and the changelog
were also written with the help of the LLM.

I do not have the hardware, so neither the bug nor the fix has been
tested on a device. The validation so far is:

- code inspection: br_vlan_get_pvid() is called with the bridge device,
  so it returns the PVID of the bridge and not the PVID of the port;

- the VLAN functions of the driver were built in user space with stubbed
  register accesses. With "pvid untagged" VLANs 10 and 20 on two ports,
  the old code selects VLAN 1 for both ports, the new code selects 10
  and 20;

- the driver was compile tested with W=3D1.

A test on real hardware would be very welcome. I will add this
information to the commit message if a v2 is needed.


On Tue, Dec 15, 2026 at 2:31=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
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
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
