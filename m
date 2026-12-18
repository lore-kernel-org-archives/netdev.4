Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575829;
	b=OXK0Mr5kqSvc1aA35dPyDI8SUqqIAUvjl9pRcXhVZdf8Pow6AP8umA9c/I2xnP9TstvG
	 ISrteTmYS+39iI6dmEETTcLKqZCr3Homa/+ZdJaTDZA587QBmPxalQCY9ejMOAIjZHb+6
	 4yj/AEOdetHjdCbNK3DaNjkod5dT6pt3V2SJTyiH0lIoqTE4pT3NttNhqqETTHxzefwhh
	 hKO9ZcObPrHU6RaiSdd/JfdAdREc09LecWKN30K2QTCedeRPqxWtxbh4qvGoh8gmvCU7F
	 3J5+gQSe+v78PdwkrzSeA9EBKjEbmM3iBNMq5xlBnkTbtPCl78PaX1H3cJ9P9lhUeQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
	b=loTmCPnPhWREk2IHO0t6QPBEELsNBgnoKSK8nwY9IyKnuZ8m1o7NoB95zdb3KXVoXmFA
	 CCbOs2HNd1TSMDZmvAstaY+AofFUBR0VGThT4iOrXOoNmBiT4p6nAeAerGE15EXtaFyaJ
	 FFu+sm/r6870utx8B9blG3Iu48nQd19d5aG4MY4pO8NK9QMKdJAl/zETkdAl9jwDdxZDK
	 fwWEqQN0wlWwkNf7IZsflAR29uhh+dqWHMyHO0H6kOgTLuAhroo6Z9qLMp5+mFRAMMxZI
	 g04H/YXGem9/QS3s1TwCjz7t36q4EKXKlYgB0QmUaKmB4fkrq6D7SnDTCQ5iTqYb0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8vPJMjW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C571606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C571606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8vPJMjW
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6806ed4e83aso311174d50.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797575828; cv=none;
        d=google.com; s=arc-20260327;
        b=G0kcSc92T8ffJB0nCUgpPYbXFOf2pwx6PEn6/JtB3ct7fAja/k3786kN0QLChvfpw4
         YeKH9ojn8/bCEY9EuSeNOYJXqs5uLrlL+SysTGiI8s5+oGBDxcptjuGTLB/UFHXdjlV7
         OIzmD6RR0c7s29lW3YdKAwR4EB9NumrZ+ZPJzyroPcuMbsgGbPIUBBGalh5wuthvtpbk
         UbK+7cwEEHoPzivteWjkXIaedS9xcdrDuIH8pBH8ByqmQWKr91X4osS4nwSxpER/j2kb
         SUgHiEy59uXU+aPejUknAv19gIOdmW+wNxHEO1d/BhKAxM1dYFh1LtPSwEr+lYpYe5sl
         LmLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        fh=/JUPOJWTS9dYdUioYzuTOnXhqKyU27Z3j7SpIkRi6TU=;
        b=mEPxNR7MjFhCv0cmVz2axIMp6L9caXvUj5z2p3ACGs7wKKBNQ3uG+QV3xXxCtI+AEa
         4z1Qsyg147jDaYnv2d4AqQV1yehGOSQJv8V+5Hqvw6AeKPMil9r8HSdbcy0dOg5jbZoi
         hxhi5Gr6fX76wqpTg7+5Ds1wu3q+XyyeJqvvoS+CtJ+69rLkqOhXRX7G5fyiSXKHYCTs
         J7uiCmM8/2OtriACJh/2CmNFtpMZr3YrgdOr6jh66HEnJBiLIRlpjhdOSfNKRlrjSSgq
         CiK3kzOdmrKiiUHNyZ56LQLk+7o8sEdIhvgvF8CmAhykhTTtme+vldriwoPkhmV2cXb/
         dhMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575828; x=1798180628; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        b=K8vPJMjWddmGIpOp0zWsIiV8ND5da1C5lYeajMKz1oFGYR0x/RmDJSErKB8oIHCGTB
         i03xyZaqbEGdvgsR2VlncEA7elXGci4hhbuvbV2fEjJuDTB9/U01yBxkG/Q/X1YpQPVA
         xMcIS6+Wf3/vUVwsr6suIAfMH8AY1utrS9gk/Dd0+t8fWM9aPOcxC17Wjg96TttdWqTj
         xaqJHPLP1D3XDLvuX6AkDcoyoTMbOdcEuIzEhaNCKWC5Wge4iu6kKC9gZa+d5xaXBQSY
         Li0B/K37ipSCwADhtgwiWzemSOP4IttulXNLObkNjJ6Zz3a8W3/+k+YGXb0fP7MfkGZX
         0j6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575828; x=1798180628;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        b=JuqsPJdTlOow/qJORu2Vh9g38G24AhRrrBNuQA+NEdlvzO7mmXtJLGD/rdsXHZHZi8
         yVcRqFtC/XeyUOUMv/m5G82C8yhR451mKW3Swh2/MYS2aqm3wUWrBc7rodj7zYapHP1l
         d5ZK9zWEW+QRSAOBD/gqj+FuY0gVdTNKabtp1ocesZ63uNPh8x8Vc/qTELl9VFRvmaQ5
         GAUaiqDPzpKa0UlyQxnzRCph5xPUhEIqxB1dJPce2q+5+c68Gy5Ym9qMTFAIuV8LM1pF
         zLjtJv10P89fM7Fgk5ZdXnzk+xEz/R7Ac0T+hGAM5YLOrM1XvWl+wM6He/WFM1ETpzcQ
         WqvQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ+RjPO4pVdADyzECY1n9I7GowMas5hRD01U4SWOKZPeyx2vj7WCbt/xiNuXMpAcldRJXgWrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0wXT+2FT1r6fTP81gQXHoFiwXWanCQdGJ/kIOn1P6nxQmM/W2
	9RK7M3dBl7sRCX9O9c7BxzE1obuRLqJxCi8BMR4N4kk4i3AjKMYzM6pZTz7PxR57m/YAjr+cTMH
	4UO/sAOepUHZZ4+K6k8YdBLetDHKdj+I=
X-Gm-Gg: AZFdTZfs8Ka79YD3+rK12uNfQBiLaIsXENuWrCxi6fsbjDi1Lgi9RJSzjNug0AtNSvU
	3Nmm53RxQhCVRlIa0VIlQCnzLsNRprJx+VL6aQG3UAEaSUwrhqwSXDJ0+KzjJm6rFsSEXCWMX2k
	yCtWuV5aoF92cdUUWazyJXHzIljveIazEHS9eev6J8uaenVwipe1qdOc904CCJqybnLrrsRuHpO
	CdinarXQmSiT1ZiQ1k+FjDIYQTRvtlHT2MOGtKEA7DqjPU/mnzs9ChHQYupXJJfCI+kwLNQ6Vzx
	ZBjLV7+12BIn1CipkDx4AtrH3+ehZ73T0a5KfHyibSC4icUyJgeFrNwm/E6e345oDiDNpGKiiy6
	s9tnB1Tqu36TVMb3JdAmu0RqocBwtqfoaE/768IaGPHNIIY/dtJgiabm4VUHJ8Sw1JHRxsB5Glf
	NmM/QBEpD34QzzoYMA4use914cvFCa5EqDZIRWSEJqeals/FXikH65sS5C+McJnOuXL4xVrfb7h
	Q2rwe8CJ9NtXb1nvjAYAvQre7s0woPVGNWlKcTrQUNw
X-Received: by 2002:a05:690e:80c:10b0:680:ca4f:9f14 with SMTP id
 956f58d0204a3-680ca4fba9emr792594d50.44.1797575828344; Thu, 17 Dec 2026
 22:37:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 22:37:07 -0800
In-Reply-To: <aySmx-SheYHkkE6o@fedora>
References: <20261217084052.499-1-luob87709@gmail.com> <aySmx-SheYHkkE6o@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Thu, 17 Dec 2026 22:37:07 -0800
X-Gm-Features: Aa3M54qpUAsoMwTPvThv8CZdq4NNb7Rj6BztnTcLnQyMYw0vCvCmW8ZUsvpa9to
Message-ID: <CALa7h7GOqXyNwQZ2PoWfO3CkUT5JvtNWLcHT-r9bDVEoc8gcWQ@mail.gmail.com>
Subject: Re: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
To: Hangbin Liu <hangbin.liu@linux.dev>, luob87709@gmail.com, 
	Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Lin Jiapeng <ljp1205831794@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending in plain text for the mailing lists.)

Hi Hangbin,

Thanks for checking and for the pointer!  I verified against latest
net-next that the err_dec_slave_cnt leaks are already fixed there, and
Jiapeng's series covers the 802.3ad UAF.  Please drop this patch -- I'll
make sure to base future netdev patches on latest net-next.

Best regards,
Bin
