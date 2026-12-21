Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.195
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852493;
	b=ibCXYPXE9mGLiAA8hHpxTH/z2qOvTf3rhdfA9Nq/+ARjDC0HkjNYlPGtYUGbZOcXz8A0
	 KqraCl/+CS0i6PAPyFOD82ZFXJ14J7qMVBx8xtm89bbqmdLBegvX1Nd4RNLcKCHd1PxAc
	 GT5x5dKq51eOEU0waPNcAc07GTd0wwi2PAIRrzWqlKVN9sZpwU4yTawacv8Hy99t+EiVs
	 nXEB/2p7J6ofsdIwLmUxX+6zutFIa/S+Z3iOufGyBmKTpS9OUjBxy7bxbqWBH8UIA/baW
	 77i+lbEVxEjtrZtxqtxZF0FcAlMVPP2GuEULV3MmzXzIHGk7PtNDrEul+JVuyQFp4rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
	b=IzE8v1KVgImHaKokp1cIRTxCud8s5StErxI/Qkh68KmdEMFBdCIkKDXikCwXVhqbBtKU
	 MNQVQKuRm+Y3L2yCH5fmqfcguC4fD7Hc5rKqeUo2WRKlh4HMjmwIb6LQfR9E5VpuEgUC0
	 8sBXgfmC3yPiAo6YVX//J4Asj3jaz6tkrBbQgfUV+SUVeKtwAbV6W67bC3pRsVKkM76P0
	 V2GCH8Wh/rje4jvlQXSfVyFQpd/uIrDRSYcl5pbRbTKTypu6vt9UxIAkVjmZaE7RRMf6O
	 Np3Qn17TpphvJKoEy1OWA9MSa5dY6siJAMKRond5uccVTUdXdnuKPmN4ML5q5wr7x4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.195
Received: from mail-yw1-f195.google.com (mail-yw1-f195.google.com [209.85.128.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CDD606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CDD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W
Received: by mail-yw1-f195.google.com with SMTP id 00721157ae682-8b7a47e4595so362087b3.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852492; cv=none;
        d=google.com; s=arc-20260327;
        b=GRIz7wRAHjSCSuTk8wDdb4/R26YKKvxZsmTgBs0h/PkrTK3YJP8ctYcn8rSUCPhtQy
         hKKk+u7hV+ZD2Z8X1nk+GuuaALiMjxgdLu5Fsp5TYC1BwbxbsAk5SaEI/HBaw+Qz2f1e
         z5DARR9pjsOHTk89CE2P5H9nD9RxFfRnaTGmPoFTcpJuJpulnwTeB/WdOT5mhkk7SkAO
         OPR4BdZl1et60gb6ktfggZxa1UsvcCn7770hAxGrlWR3uajybG9twiHuqFIxXMFkOtuH
         nF1BA8cjCAQNy0yVExwNpiea75qYQOTDhBg+SovrZ2PXpLAnvsLe066GTbsk2zBjueOC
         IdpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        fh=neEEIlxAfSm0nuYCs1jXi/DDoYgoU80MBPA3222gQCk=;
        b=KPBxcM+/nMVU1pVQx6cUealQeUuYzrA0WBKCJOHoPd+ZHzhg2yZT1fZm2egLUdfvDu
         QOyCGK1tLBLDHb6vhxGIkewLs9bAiPuBo40y5cRbvDpUZMTbyxz06R+UAkqVxpb5ekSd
         awDAzyPnQo+FIu+sMu896xmgAnlQgqMjR5xRXWfOcZgmFrPi3rQFZdUekuEXQG11sVG8
         BeG4gLdTapknjU03s/O/odwguu336PwLmPsnvbXHioqIJF+uThZxt9KiDbxcpiTqVf9m
         EG7tkXrzyOVT8mZrNfG1OP+M4QcStDCvKsWCrR38HfQefar7ioP1RFAik6DQ6vCB/EJj
         q0XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852492; x=1798457292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=eEwUj+8WLO6RfTP+aIPAmGMy8i+u30e8d/Y8dQM1c722ql11DugTqTAuFZ+je+pwqA
         lxP+GCtvMCT4STMGXldWnsn/96jWVGurLdNoLNCHQ9UTTjOpKzPEgzB5OQtejiocW7Mo
         /OvmpcqkwTRlVSQ97D+EBky/DXajwsfN1MCWHbfTTrwU+FQxehlupStOjKoiIWEWZ347
         adM7NwKo+A7U2/4YrDs5sps5/O0zkItLlC/N8/Lpy9b3sHGP/hCojZdcCMrl4pDYg0Jp
         /iWClbqnPfXFoHaDZpFh4BgAuyS+jLkDLfer1F3ggjUtHXKHqFOzKMejUPFF8VN+VtdT
         2UnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852492; x=1798457292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=zG2IozrvonraJkp41IOURoSksnUuBo/Fduq8v4uoKnOsetLelxtA+7A7+G7pp3wRwh
         ETp43wdP2zuaUOC26lvOZAqVvYnJIFMOY+AolknLP0xmLKxJhymH5Hc3kM3vpYpjWxFx
         AaACg2qeyBCOmcn/F4xQpR5K2lG5HA9D/KLFrDx3lI2Zl2V4dBm6RyQa639lXvlGF9BN
         qHeylE0sEuVvJ+2FXzy3sKNWNmcKEMl7jGO4oHNutO3y2Ut5RYrddT985U87Sta5sp7o
         r5XOPGz1b2aSn8LqL74DQvRiXkXWeZC/SjoHzzurqrnRHtgkscjvMKNjkQIjOxrhMZMV
         7BQg==
X-Forwarded-Encrypted: i=1; AL+hErEBE9iaHcryGwIEWKYicPA3Agi9jNBy12srIh6UN6rUVjBsUdAxdn5VyghqF105ThYScDfOdig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk6RvBRkgSq3vko8/FENDNMN0oJrciu4I7TDdQdCZvzX0hNvXO
	MjJ6XxCHojiARSWZ5waHr3IvmG17g8Mi2IHCcFPkJq3QAUpVBpFaHKDXocBx2fDQPojLo92CSht
	52uihwsGHbZJfcMTzdRqclHmODW325GI=
X-Gm-Gg: AZFdTZegl5hre/lJLaJbMKfzir0kvVOjIAbKNPlVm9dprf1uoMmEhoVvnYFDmEJcg7D
	aBd+SwsgWg+oIczhxCYALQrn36TrIIgfwxBSaocq6tUzS68D4Aan+UDiEHe0fxJsvejLHIe7bGM
	97JLvLXixwzWk0MsbPnVbYY6nqvvDxilH9SfQA4FYHLyZ4twS0eY7p/WcWubtQUSKwXqaNLLxAI
	PPniEWLJsr+XorJUeW6KoWKtKu0psMe7VVN4gVthaRIBPeXNnbyaTNaVZm+qQXJGpPidimV88u9
	yuXCLf0jYsg+pHLZdrZrEzPsf9PvBJL0KSDpn1YuWHB3iSe23qPX+0H3cq0LzJ6pyiwcQoydm7q
	pekzjiSUIgTYik+cToJ37dDHSb1fiTW90Un0/LzDEXAWo9zXEfEs1uRm/vJ8=
X-Received: by 2002:a05:690c:9c0a:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b8dcdc48f2mr29840437b3.15.1797852492528; Mon, 21 Dec 2026
 03:28:12 -0800 (PST)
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
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
 <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com> <87tsk8hvga.fsf@bytheb.org>
In-Reply-To: <87tsk8hvga.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 21 Dec 2026 19:28:00 +0800
X-Gm-Features: Aa3M54q7TzLQRyUr6iVELUwVoKD0jmU9SlQ7zeXX6OZcutIACtkTHIA1lPxZnJ4
Message-ID: <CAAwbnpeBD=WF3gc9REZTLjYW-sg8Rheh2rAVOxx7QTtY0GAU9g@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH] net: openvswitch: only export ND data for zero
 ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: Li Zao via dev <ovs-dev@openvswitch.org>, netdev-bot+sinfo@kernel.org, 
	aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:34=E2=80=AFPM Aaron Conole <aconole@ovn.org> wro=
te:
>
> Li Zao via dev <ovs-dev@openvswitch.org> writes:
>
> > On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wr=
ote:
> >>
> >> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org>=
 wrote:
> >> >
> >> > Hi!
> >> >
> >> > This is an automated message. This series looks like a fix, but its
> >> > commit messages seem to be missing some information:
> >> >
> >> >  - How the issue was discovered, e.g. hit in production, hit during
> >> >    development, syzbot report, manual code inspection, LLM or static
> >> >    analysis tool scan.
> >> >
> >> >  - Whether the issue was actually triggered, or is only theoretical
> >> >    (e.g. found by LLM and not proven at runtime). If it was triggere=
d
> >> >    please include the symptoms, like the stack trace or kernel messa=
ges.
> >> >
> >> > Please do not repost the series just to address the above. Instead,
> >> > reply to this email with the missing information, so that reviewers
> >> > can take it into account.
> >> >
> >> > *IMPORTANT*: If you do repost (for other reasons) - please include
> >> > the relevant info in the cover letter or commit messages.
> >> > --
> >> > The evaluation is done by an LLM so it may be wrong, if you think
> >> > that is the case please reply and explain.
> >>
> >> Hi,
> >>
> >> The issue was identified by a tool developed by our research group.
> >> The tool combines static analysis with LLM-based analysis to identify
> >> potential bugs in Linux kernel drivers.
> >>
> >> These issues were identified through analysis only and have not been
> >> triggered or reproduced at runtime. Therefore, we do not have runtime
> >> symptoms or corresponding kernel logs to report.
> >>
> >> Best regards,
> >> Haocheng, Yihe
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
>
> I rolled a quick test using scapy and ovs-dpctl.py listening and was
> able to upcall a code=3D1 packet, but on my system I wasn't able to get
> any kind of primed stack bytes back.  Maybe that's the same issue you're
> running into.  I'll spend time tomorrow looking over the patch again.


Thanks for testing and for taking another look.

I have since completed runtime testing. My results agree with yours on
receiving
an upcall for a code=3D1 packet. On my unpatched test kernel, I also observ=
ed an
ND attribute containing nonzero data that varied across boots in all
five runs. I
did not establish the provenance of those bytes or demonstrate recovery of
deliberately primed stack contents, so that part is not directly comparable=
 to
your test.

With the patch applied, the code=3D1 upcall still arrived in all ten
runs, but the ND
attribute was absent each time.

I have prepared v2 with the runtime test results and a reproducer; the code
change is unchanged from v1.

Thanks again for your review.
