Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996567;
	b=SBLDVVnU/DHcRx7qcfK7rlHwDBwxb9pNm0P9Rpo3nFLrP3vfGfqTtdrHLbY8ydQ6vfDc
	 7xpK12c70Nd+7m9C5JPcV8uAO3Ii6+K6mR5kCCKJB1wkOCBaSp/ltOMXmV0CxPoULNKVy
	 HsR07lNiAHb3wPiOMpgrJ9SvASLs8knqHv3x0TQqLwPjacTEsnv9FVecpIAkYe8WpGT7V
	 7Ta3r2q8VsMEu85nqiC3UbW9RaTcR6H5tRBGCBTI88YuljXOwVtzqgxc20otdJPFdCv2D
	 5YQR5wsW/nDhr3A/pxiWUmB4R+33WyKon/7TTNhoUNuwzLhSHwWOOFkK+SAGRAHJnVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
	b=4VLUZd/3mAnSIJc1HLa5hGX9LE95vxNMZ9LO51oUUKjI65WLL0S0OP/XO/hK961yLxUI
	 dWNwDaDPD0OwvfcQbal4cA/acLq9CV9m5rjitLL3i0C9NiOF6AMsIX29kHWmDru6J2pgu
	 YAPMwYj3SAWQhZOejN5aPeo/a9ZHj+v354SVPOL74IfgALvv+aBhC+jMcfA9XgWdFXqbI
	 neQQBGL9Km8fLbHLz85aJRePzywOZnwQwdXIsOq+Mp7RCTGL7cBzXkrAAaFO6jZpcDj5C
	 2MagjeqEzLWt8wTGBohYc/sa5NfKHfVgZCsPu3JB0argG7uUHd0ZrNrdBCTyGpyjtXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S728TNmn;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6B7606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 03:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S728TNmn
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8665653f0b6so912103a34.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996565; x=1798601365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
        b=S728TNmn/v1UP/lOfrc199iChNkzXW5D0cm1q5cAUyENhUOYvQppixmS8HwiBEgFvv
         RONdUkW4ZEBlHg0gcgTCOn3y0R2oje2lRVZGA2up2Z3TZwSgChCB+0J9LEIfM4Ue/9Vl
         hk4rhJZhXht5Xmg+VIWRwzTnIJKdk/oWZm9tyMg9sgQgce/1yu9LpLy6F/2umvpLrSnA
         5TBOWce+skoey3Xz2wbpK/cjhNzoF57rlw1Mf/qG/a6/GjyjsHl8G4PcyypCeV16rNRn
         Qm/YDTjXwD/sOeZANxHyTqVMB0ubBSWoTqoHF+6L6cb/unm97K8L9ZEUaEqkeg9bRFdC
         s0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996565; x=1798601365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wm7m1edO931fcudOfg7V1OzEpEE4S/T4/7P8F7Dqk/s=;
        b=t3x08z7+9+NrTnNPPSD0aDd7TQ7yOCVB9kJKm+EPNoX6XFfDNkdRctAxtP8uTjCZ7v
         MalGxLAz+b1e8Bub8fGFhAq7ZK3rvLShqz8bsZVxkkPGaDi9SJLIk18F93dYftcFI1yE
         AVZsf36maYz0XRnzLtB1xB+8KT8rArGwEvJ0/ovxmRj4ReGIThqPqEt0wUynrtX90xKl
         omY4ZBmbnp7e9S6PO/0vnVZO46LA71byUcQtoTqcOlHEoyFk7WqirwP/ZVkyga+PpjI2
         upCwB58ZJcqXGVCBGsMD3EeOfQg7oBq6rfZgPA7SV8rVpY/pZSxwsc6CvsvwbZj1YAhT
         eIZw==
X-Forwarded-Encrypted: i=1; AL+hErGanWM4YMKY55z49y5xNdFxiwpeB8qtVBKwswnht0pGMgCt1yN76IPRZz++vnZKyyEYrmRR0HU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkLLQuN+M+Cv7SXs08/7sCU0Xw1B7afrGI0RkOFXwZwmT70YOM
	s6Qp7SSyRUeRHBqe9uLrrQSh4bOAnMJy+WbT4vOv4iVGrMt1WkzhQ2yB
X-Gm-Gg: AZFdTZdMM+ujZ5NDyG+Kbtwy50qR59rZKIoqrPtzXsdHuK94GMT9jwKKkNxiw1c+Swj
	pqpfOkDtCXskr6pC4mwWteloh2VJVg9SX7fKgwegqNovT1C4Uhm+ZdWgASk20bnJDZmfnG1KchB
	wZpXMTrFarYWfWlaXASN/2kAdbmA2dA/rqk2akWpcS2p9saj3TIuxUlD8AxnuSi5doC8ixr1Trl
	4vkw+GWBumhi+x1rdQec/mA1CHjhHzvEaPuTW4iDheGzClSW7ViUZn9UofdGRGk+S8aVM7FrAQb
	2VgMsIuThiTkYGXKj6PSFGw+qXTIdfgiAs5IaCjnWdzxr1zxNMlsrFPsxy5kSA776pt/keopf12
	Zkly+XYISXixYzLPvUTigtzBwkx6I2FCxhCr27TdHQ5q5Sj4A7UAW7l/nHjs/o3cHk7Br/vbCQl
	d6bNMy7uaABSjsmugyrNLHFFt9iCmUVlH72zDrcfM8CmsR3duUvdSwsq/nOxKfRNi491UaVU8YQ
	SklreZGObvOVx6qitT/16ikjovdc/qmnGPmbczpHi3KqgV5t6ZSEMzZj4PV3nrUoHJla63Em5pe
	Fsmwr/kGYb3Nljoc0rICYZzSR+E0mU80r0+VCa3vhLFs8NbPslVVWzvRUhtjlhRc9Wjsg2rK8xl
	SLqcpmdGUsyXYWFUExAPvzU9LVpr2QTiEuRyzMQo=
X-Received: by 2002:a05:6820:3513:20b0:72f:9ddf:ec12 with SMTP id 006d021491bc7-73ac40f83a7mr2620320eaf.30.1797996565489;
        Tue, 22 Dec 2026 19:29:25 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm12030755a34.23.2026.12.22.19.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:29:25 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog setup fails
Date: Wed, 23 Dec 2026 03:29:12 +0000
Message-ID: <20261223032912.2922012-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
References: <20261222215135.2691026-1-bailuyao1997@gmail.com> <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 11:00:54PM +0100, Andrew Lunn wrote:
> If a register write fails, you are lost, the hardware is dead.
> [...]
> With this in mind, should we care?

The switch is dead in that case, but the machine is not, and the
interrupt that stays requested points into freed driver memory: reading
/proc/interrupts oopsed in 2 of my 3 runs. Commit 66f35533024f ("net:
dsa: mv88e6xxx: Free irq if checker setup fails") was applied this
month for the same sequence in the PCS code: an irq is requested, a
register access after it fails, and the irq is not freed.

The same return is also reached with a working switch, when
request_threaded_irq() for the watchdog interrupt fails. I ran that as
well (emulated switch, allocation failures injected into the probe):
each such probe leaves the "-g2" irq thread and the 16 irq descriptors
of the G2 domain behind, and with the patch it leaves nothing.

For the polling setup leak you asked for net-next and no Fixes: tag
[1]. Two questions:

1. Can this one go the same way after January 4, with the changelog
   rewritten around the second case?

2. Is that the rule for all fixes of this kind in this driver,
   including those after a failed register access, or do you not want
   those at all?

> You must be board if you are modelling dead hardware. Please find some
> other way to entertain yourself and don't waste our time.

I would like the review to stay on the patch.

[1] https://lore.kernel.org/all/04937d75-4fdc-47d7-8717-58963833e998@lunn.ch/

Luyao
