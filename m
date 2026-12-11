Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991220;
	b=yQetPyiRoUwwpdIePR4fSW+G87oWdlxsmXk8vBg6YH3okPYIFFrDeeuYlYX23iQGDfyk
	 txwYsNadqMT5/AUah5G7O+BpYUB8ThPGoo3hCzfZO+LwoW3O5Pd0sfsAT1m5X9xsOBoPQ
	 xE/XFAz+4Lvq2FmZyjNIho0kkyTP7nmVOli2DwN+7NnxIj6u81Ajd51XYj7RewX4vDMMh
	 CBx5X8k+5D26ARvX4gVRL3pmeirTB4r55zAKgzJGCm0Z0C7txZRwgMO8NDkLphrF32zzi
	 y3nrHeH0LM2egmuDllSrJ9xEffnFx1pN9F7YtTEYKqNt+QyWJt2jO69Bo3bdFydsM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rcwl65Pk47dXhVdusUEAY72ZVmUQLpB7VFDDToku0Ho=;
	b=ZBhE1MdmougdIqAVM7Dkc0/16F9lGWYjfaZq7K/oBrz8Edlk3cbxCKeEvzVT2QrbETXE
	 YDiH/TRv4in6JPMr2F/QlqoTfZ9n7IvOO/+T4IYEClbLhE+Q3hHTe61UK/N7+Gkyrgdyh
	 7vX6+Ge5x9S5+pm0tGIn11L56BCXS/jVtMDt5T/lyV+rz93QgkMrCWpzcI9JYFma8GuBB
	 3iueZfDmxYOa0uD+EY9M3Z+eItHOHx8dDCXX8x5lZK9r2IqAMdQtF79SOCjibDvPUNf9T
	 WKGm4r3COZBMBnabIBaKr0kx8crHJPvdcHlIdA8u6eDaZOn9RQdUPEt2Wcrx+E0evWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYa7R2ym;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB3D606A33A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB3D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYa7R2ym
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so317264f8f.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991214; x=1797596014; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rcwl65Pk47dXhVdusUEAY72ZVmUQLpB7VFDDToku0Ho=;
        b=GYa7R2ymC5oA9nC/1hwFboHpvgFgeO0Au/Z8c737eSIPCn08QtEfnaUkTm27ZIo3K7
         LdItiZmIyEgJDrCmoVeGz6uZAHmJ/XA/3121haFgr+G5Ep0+BaW1QMoqlX4g2muuv4PO
         OVrJZyL1hHSFr7Ln+0EJbitln58XHl+E6c5Rh9AAQKATBJYj0gwxbJ3v1GYlEcGp+9Kn
         fb9LvYPWRnpIBnC00LVpFQVEWF8oOvTEs4uHzVZtoqFH8QSQQUcNMRg8lgXAmq0L0qJb
         ZLM1UhT8DtwomKWQb+iWhPQccawSFPhyA0vXB89lluc7/Z9pZVj/H+KtSpe05l33iRbe
         5x8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991214; x=1797596014;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rcwl65Pk47dXhVdusUEAY72ZVmUQLpB7VFDDToku0Ho=;
        b=JPDO6WHr8MKxlePx8z7NXFuHjhIAPHepTBdQiT9ck1INFa/6O6YMnU/GHIXOcZ7vSB
         exDcdsj94D0q7Iy8uYUXG28S10KZF6S7Wi3BIN+cuphm0mWuaptdrJ8F2qqPBtLLgBrl
         fHk47iGnHpLo3c5yiS6YYibAFtaXjcYQ44qF4ERzbtKPuCCN2DlADYMSErNRGyMdBFJT
         F43EYThiT9kMooALMIweertWMGkn/qrWLqKTWnoPC5r2ft2kJeeS0MGd11jlH4KQs1Eh
         1wqDO2tqdV1oSDkIJvXQc3OC0bcUlNt4DlCEHT73/i23ItMaMsZWLQ/R6Q+QNYPTQ4z/
         5gaQ==
X-Forwarded-Encrypted: i=1; AL+hErEVG3rZDZtcA7dgbbUkgiULozK938inL6OUqU8lL9IxXnOTRTvZnjZG0Q7ov3+ylh4b649EY7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTLxr3lY1gTIYVbrvntvJrB9xxdGyy/7qx5LiZY1lDM2IFaY/3
	CWGro00fmj4MgCeA9VrQn0mHyi8H+W0YGIYoss/IIJzymsdAigVjb7VJ
X-Gm-Gg: AZFdTZcGb4HrVg3/1Wh/oI3IIIp0cwxPl6onYzPlAJJkUpmja6oOqWfu+pjwFqBjj7s
	imnAHbWPs9+ah9GACq4t/8HSKxP1N/qXF/ZsxKpTDZ8/rJwZgCM+bR4BT6F0tmSmNbffmn4pq3J
	bu4jYjuQpI10v1um0vM6Aglt+iVzs5uc/IKR3hQ1Gv7Thz+mobtjytsm2MeD7U7OLLlpciWf0ji
	CjsxpxVC4OHAIlEvtF9/5O5CGSGWxA61klLYJsQu9ezhGj4p8bGdicA6CF0F6ph9/rhJ4wIWDwU
	IaTEIEPbx1vyo7eLQIVWIw/60LMLLsroDZrsFXQZxmTGQqQZaEI8lZ1Rwhxo+/OJnjNFA4ty0SR
	HtVe4Cjvlw4VcHEm2Ty9bRjgsRwVZS073sPd0rPW9vdEdkxhxkStwXqBaXEX1t3zvdlwfgsII5h
	WHL2ky6PC25Xh4p7CEZla5i8soUAkvfzKdxlqAbgJ75Qdt9TfL/oiUSq/waKEL0/t8CKa2unMRx
	DHlYxaoII/ycoD/M6i9PPxXJqI6kAL4BTApVDGk3cu8mrUDW+e9956JNs1yGZ36BmYObCgS9ir8
	vXC8xX5Abu6EpoujDhsyBFpoaMQ1WNo7dPugCB67BzIsnbgj6e53ztqPPr/jma48+NBt2kpMpUF
	uu+1ynNDjIOuWrBUt
X-Received: by 2002:a05:6000:40c8:b0:48f:bba5:732e with SMTP id ffacd0b85a97d-4e33e59fec6mr4056178f8f.57.1796991213696;
        Fri, 11 Dec 2026 04:13:33 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342534683sm5085606f8f.41.2026.12.11.04.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:13:33 -0800 (PST)
Message-ID: <6b1be8ed.23c15edd.233329.75c6@mx.google.com>
X-Google-Original-Message-ID: <axvo6exfKS-ynXb_@Ansuel-XPS.>
Date: Fri, 11 Dec 2026 13:13:29 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: phylink: make PCS phylink instance access RCU
 protected
References: <20261210125914.1112762-1-ansuelsmth@gmail.com>
 <84357f84-b76d-413e-99ab-da8a01ea472f@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <84357f84-b76d-413e-99ab-da8a01ea472f@bootlin.com>

On Fri, Dec 11, 2026 at 11:35:34AM +0100, Maxime Chevallier wrote:
> Hi Christian,
> 
> On 12/10/26 13:59, Christian Marangi wrote:
> > In the context of phylink_pcs_change(), phylink instance is dereferenced
> > from the pcs pointer present in the phylink_pcs struct.
> > 
> > There is currently a fragility where this pcs pointer is never set NULL in
> > phylink_destroy() and would reference invalid memory after phylink instance
> > is freed.
> > 
> > In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
> > memory can be dereferenced and phylink_link_changed() is called on freed
> > memory.
> > 
> > To address this, make the phylink pointer saved in phylink_pcs struct RCU
> > protected and access it under an RCU read lock. Use rcu_assign_pointer()
> > to update the pointer in phylink_major_config().
> > 
> > Also correctly reset the phylink instance pointer on phylink_destroy() and
> > synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
> > even if phylink_major_config() already cleared the association.
> > 
> > Conditional RCU synchronize logic is used to handle case where a PCS is
> > not used by tracking the RCU state for the phylink instance.
> > 
> > Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> 
> Can we ever hit this without your ongoing PCS work though ?
> 
> This should be net-next I feel.
> 

Hi Maxime,

actually it's totally possible with very bad PCS implementation.

If the PCS change is called with an interrupt and the interrupt is not
synced or disabled before calling phylink_destroy then you will face this
problem.

There is a timeframe where a kernel panic (NULL dereference) can happen.

-- 
	Ansuel
