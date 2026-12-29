Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546054;
	b=ZzZ0AXJLAJWabC+HmQOFT2vobXl+9wi1gUb/JGR+wxpGkKA+yfODJTsGDX7SWuWSgybp
	 ytBTVHpKPgkST7jwjzuR1tHkWAluP27n2Br8ouBYF/cYZIvTOvBexl127v3wOeOhFaFpx
	 J0M3eRvKUJTtfK9R28D1amIxItule77ccZTu12b0YwolIOvCwR87qd9XqrSgoZjxVAX3d
	 oKT1z6i/lK1OpHJQQ9zwmpvcpyEMDmdVDXT6kBqsj4N6uRk3g//vSsB0I8Ue5P2/NI+Vw
	 5+5heyegePYz7r9SEkYsQjQAITJA8Y96Erz7GhW3O0dwQ1IdClLmSbKoESLSXR0MrXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
	b=i0FJM55Rk8PXTKsmHK6m2zSbDggr2ROXXP+7zg/QTD4lJjQuDQydFyizlsZqqlbDLMgB
	 54oYbnZ4F5z6Azx1/zE1JIMzPRySlsFXh4jtesIPO7NyOujvxgNjN4QnevP2+fngLrP88
	 9gt3q3/wne5M2seqqA0l846WcYQVFTsSoMMxJnzU4XWVJrlKBkFSf8apb0aiUdcWYvmjS
	 bHrcJ4Yu41kqyRu4vt3BLw5bnLde+IJm7pG4z5cyKAgwEU59JOGkVQShbcxbmIqBNkOtl
	 ETHa1SoPHL6N6H2NNsiuqqoLVNnroeDhzZMjQ3gWBFag66LS3uF9zJzzVF5kmE5a8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43162606A6A2
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43162606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so4829157c88.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546053; x=1799150853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=YKeclBYIXhzSMmcvCwsVjkazJIbvVferiQk5OuYT5eJJC/+i0lqpztgTa6d+xX4FJI
         zyD7qMsxCJ/sVTWShHlZvRevd3r4RQQoMlIhaKOHugZAg+QQVgkcWPvvQv6Ly74RLAdW
         aoTMN1siE1gzK062iv8mu1f3XrjM/1LYdzsOoWxg2heDntIg273Hg8qBaDLD5WEvgRix
         QG7zfStjuEu84PXSKHV0NILQ9+tpVxDk7tyI4uzO772UNCrFLXyrdEFvM05lxfd7w4LJ
         ie5yQqFsdPod0r1lu8BENvotQV7X/gEIMmFzoi42Lqi/89J54zk4uMl6Z+55OINPOoCb
         8b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546053; x=1799150853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=wNDVBpJqdy1R0QchStLoDy6cC0hqFn1RDHeIVkG6dCNrzjYOAz6qU+J+AQDN3dFF8r
         2AehyPk3JKLl5sTY37u0ErQ+MuiMlD15DTUb4I3hXAsrnH/CMV7voYJMa7Dkik3UjGm8
         SIcf8719wlFSYnOfkOaoys/CvI5j3Byulbe63Bwb/ZTMxy8bWlQg55jAosMG60SAuuDe
         sbVbEcev61x+X3oEgbHLghrEGo1Tl5BSqv32bzeUu27MS75VO/MDFP5CvXDZe0/lghVW
         zky1NPORgZ61o8IPC36m6GJzA8LY/MxwAIIAFM9o6ls+BphKznuu0bRzl6RQvFagxV+z
         2XeQ==
X-Gm-Message-State: AB4q+uG5RJAPutdnu7NA5YSDgWfqTfLZrGmoDa9KhJ2mPzQWH9K9HRcu
	fYi5i8+/TxSLNR0eLq50VphgOFs8vE0zra/uXktp8E5AhDGEgBweyxXK
X-Gm-Gg: AZFdTZfsra9JPqkhSXN+QvABd+RDm72usTW5M51Ji+w783VGTgVjFTfkNbct+wwJhjx
	9atDfFNdmN83F0UPXxc/vq++cr6ZTo9GBBtQOb0u3rn+JYskMqGgizzDilsfg/FPUJ9nHdRGyUX
	EFg6wxtLENSKkVZhpTGfohkKhx/utEV8kiAgs9wtCWUY7NICM83DykEUPN582Wt+qJJfpqy3TWW
	qA0ScDtgyWaB5aasP2wN2F6Jz3BHBDlLKOMDReY0+E1GvwZERLzv7OzMr+MKwLMUKZh27CqY+9z
	b31VxB6Ln/RWTa8/H8SEMv76fNNyVvWtHLbQS3fXuUuvBgxF2S3lZWKsA24PI+t4rN/75isepbR
	Ri1ReF3lIxLT3NIpeY5ZGWNPo/pRWpaNHwj/J7jjDvJasMUj4W0MKUKp2CRfzq4Nq4PYy5+Y5Dn
	25Mh/xBRwpoMyD0sHkf+XhxKyYSqBvVO3FY53u/1QhC/n4oaYXkPo/aLjAdXWuMqtUvT5Aatjs0
	E9KDQENCBjCK6IiAFb/6guKaUOBIVxmKltTJiITbY+ewx/hD1Rv9PIgV1UtuwHxfv4sWMfnKNoi
	U0JEazcmYfu2VoOsHvKhpVaLnvI34airsp/DczKlLcAf2m9t0YGTex1SZPhSHI+6Hi+c3QoYzW5
	SOhJWaTKf8QDv5S8sjq6fh9FYRZYkbX6t4g+4kaolDjPYEpda5DzpfJlfG2njhwC6v8/Z1O4Ijb
	x0g7m4h3NEhc4YQh75Tkyi8MkPpAFx6v7CVp9Yz1KVqrnIUbnod1vIknXPYtUTvd/Nga7k3R9x+
	NM9avbGpuwFGeWj8L9j7bo8ook+WpyWjDM0wzZPuLtCxdQr7n83ImCEW8HBhDbLeOgxzTItlCoH
	oIW+VxHsnplHr8y/hw==
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr20051105c88.30.1798546053353;
        Tue, 29 Dec 2026 04:07:33 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm100891236c88.8.2026.12.29.04.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Choong Yong Liang <yong.liang.choong@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Coia Prant <coiaprant@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: stmmac: advertise integrated PCS interfaces to phylink
Date: Tue, 29 Dec 2026 04:07:30 -0800
Message-ID: <20261229120730.1510570-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com> <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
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

On Fri, Sep 18, 2026, Thomas Karpiniec wrote:
> On qcom-ethqos with 2500BASE-X selected by firmware, this leaves SGMII
> out of the supported interface bitmap, causing phylink to remove the
> lower-speed modes of a switching PHY such as QCA8081.

I see the same problem on an Arduino VENTUNO Q (QCS8275, QCA8081) with
qcom-next-7.4-rc4-20261213, connected to a 1G switch. The PHY advertises
only 2.5G, MII_CTRL1000 reads 0, and the link never comes up.

With this patch the link comes up at 1Gbps/Full and traffic passes. I
applied only 2/3, and I could not test 2.5G because the switch is 1G.

Is a new version planned?

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
