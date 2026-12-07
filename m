Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624221;
	b=axguooedk9yax+5LdvKU1qdye3TucrJjrezX63yb5b5LeoaLqQ6C8q2Ag5elOR/dz5FB
	 a9tK0YiznrKyjhyl+dv5EHZ0+TngMz4gv6+WX+i/u01qe49l5wLAGcCEFsoyDCQUPTl/m
	 Ter/iMZcSAS3y9kZR/39J61wgpkKAb1ellAthCzATAmMF6mLRnVGL/Sim6hjlMWB3RdfK
	 HyCVewl9jU+UAUIGEzbrQsuKrpsYmb1KbL3hxLp+8p52PqI9pzj3cCOX0gUrXZoOH5edN
	 XBGO8+Xq5w49p+eOg95ZLlzTbLGmatig8vPe79C4Rfs8aP9BBJ1Os51bFv2oWHt91Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
	b=vGN08cWDxyok2gdLVuoSdIZsSD/1Uu1JMIuPv62Xnqrz6Mtjvpes6cZciHUXTssrseaV
	 xG4Ayqrv2SW7FevYhsLgxWtmPNY+zXnpRKLIxaY0bdVv1qhfmAXIBsvps7BdYMWQyv78A
	 yusu9GeyXoIf2awWTfqeUfA7JYXllqrzS4qW2q6gOlSo2/rHBWqtM/Yv3YOyHe9DPyfAK
	 qMBZ+giMXJLdoLAGfMn7HiFEQ0vJpbffuCUyMW4NSyvPqPLU8MbR/176JFUWuFAbtzJIL
	 +ufhCrR5Xeif0xah3QipFGuSH9QV0B+3SdVeOM0SHVE9pB/MAiiba/l1q51FvgyQFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+HhbS15;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EF3606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+HhbS15
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so2392511c88.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624220; x=1797229020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
        b=S+HhbS15/EVxlAJ+5av9K7kBFf2jgOBYOYu/5Fmr7GU+wBQ0LShi3BYPIpEA0D9GQZ
         gkMolTOuCF2dRZuSNvlRyWqZKLPWWwu3ttIuB+4AL1ey5K3o3aOtusAwUHUMK9OOrKgB
         aI2YR+ElOvxLTzUQHB5QK6pDjxURPM5O+RPt5Gr2YeeXzRJ4CmtQbJb0+jXAJczGqlvU
         tW3JSa/XnK2yASoJcj03huLsp2MQ1J09o8+CzbUbEfakdY4hqOg4mMH4QiT++V6+tzg/
         C7/jgGYCpGs25EHgcmsoIHK7vRAlrNPgh6MEYY+/Ryy0+47LBmvxXN5dZC3VZZnS4NJx
         Bqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624220; x=1797229020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g/ROct2J2LcDwGpQNH9Le0YoXlaQl4lOEStILTPZoOU=;
        b=FYEYv2MqGs888qNO5sZYyaR09Z0Ji7raXDMm2fujz+OSf8w8z2FqxVkxb6iyBHDOeG
         E7GmdIpR493ULyWT5NvNx+6Lg3M9uNweXnr5ClvC/TezntinO7c8N7vctCCjpekLLV9e
         lTPsWfzaOZSlTPOsQbWz/TEyElbZ3PLA3Xok1WYfepjZfSg5NOMsnRLqQtiVezRz2YCb
         lDoVxU2rLSkz+cIqr7yxVsfDZhEvkgfW2+Mho7TQM22epvNl+XS6RTW4of9wA0Lt/hHJ
         Azx2c80VVht+xvRmEe5seXQbnFy2hNMEpabnJat+gNqBuC1F5Qp2G6qnCSj4KTUSsN/l
         szMA==
X-Forwarded-Encrypted: i=1; AL+hErFf8hQMGIOFkWOaucpEtB2CR0gV0ZEML8rR7LI58ClZEnXtWKB5dJnKIg14y6h5Gh2tzBVh1wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tXc6dtRXHsOpI5X5CEkYFL0rVnK26r2WppcLDQo24zV3EuzU4
	gXvNYZYz19C3B832Z7EZW1TSlJ3hGcj3uNsngzaJffjRp2nArQ4fAyY=
X-Gm-Gg: AZFdTZdOoXlhdZ5AO7IrAcwc1Snz1808WTiBbtqcwvKIVGiKJYFgCVnPwrpdbYQzC9t
	Kq6zt9+W1PPdmUyWtHgS8aaftznFISx8xTlu5MQPZ9xA5R4T/aQ3Ws7LtLdh+zwLHBAHHnfAXxO
	opxNR5hXmBstJ3nmfpYfZ8fgcvSU/ThO4Y+7VcmBtGGKoTrqEqtdzSbi3G/kKpow5PjB4eVZdNg
	F1+xWQJ0XSPn63Qhpi84vmfViBw6CFkhLV6HhsjKVWc/r+Cdtuqs+l6c/XdiHFK4bDw944fP4qu
	U6P9aU2+ltsr7pxh7Iw/0epWlhN4JdcnGY5U9jOFjNjWXNqEnPD9ChoGJmD2LS5bFz3hequXTU2
	CazF4oBvp/I1EyKEXIV7i/aOyQaIvNtJzBTB3obDWDJLYc2mXXvDLcHtIjqqiL33LuGzjFUB4Iy
	ReQqhu7P06OyYIv4Sjlr+JPjn5Fcwg9h65AK4VWgTNOTPolsoGL+WDmrQcOyzjUj+K6aTlw+tGk
	MnwF41Deca6ovzryac0RVO8ofIM5wzlCuTWuMUMPJ2cjCv2s1eCTwTmhtNe4cn0dZmBnZtBaku8
	nlKnzj+5KwrsPGdknLIWPw==
X-Received: by 2002:a05:701b:458e:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b5d70fa997mr9578272c88.23.1796624220437;
        Sun, 06 Dec 2026 22:17:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3fa8:7eb::ca:1f0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm36673479c88.0.2026.12.06.22.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:17:00 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Mon,  7 Dec 2026 11:46:08 +0530
Message-ID: <20261207061625.364368-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206002248.1636316-1-gabin278@gmail.com>
References: <20261206002248.1636316-1-gabin278@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andrey,

Your patch closes the race at probe; there is a matching one at remove,
which this patch leaves as it is. rpmsg_dev_remove() calls our remove
before rpmsg_destroy_ept(), so the callback can still run while
qcom_smd_qrtr_remove() calls qrtr_endpoint_unregister(), which drops
the node before the driver data is cleared. A packet in between reaches
qrtr_endpoint_post() with a freed or NULL ep->node.

I could reproduce it without hardware: a QEMU vhost-user backend plays
the remote on an IPCRTR rpmsg channel while the guest unbinds and
rebinds qcom_smd_qrtr. KASAN reports a use-after-free or a NULL
dereference in qrtr_endpoint_post() within seconds. Reading the driver
data and posting under a lock in the callback, and clearing the driver
data under it in remove before unregistering, fixed it here: 120 s and
about 15000 unbind cycles with no report.

Since that touches the same callback, would you like to fold it into
your series, or should I send it separately once yours is applied? I'm
happy either way.
