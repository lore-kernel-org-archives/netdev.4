Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399222;
	b=FU+7A7hzzPheKQS+H7kStb9VocHFopZbBBjVq1iK+pYfYYqZrSgmhW31EksXlHWJIo9y
	 pL5HVRCD7x02ZQ9Z8IAo65JVHUDliuoZiiCa/JZkLlv3sY10aTATNnlFoCk9XebQmPc4q
	 JyL+dYCFpgWooKKtmfhLs2jQTJJA/Ia0APXd/mEuhwgwAmsa4gxlYLrlAUKWZy3j7c4Bu
	 FpYADWAnXIPEG2JTDQDKSO4rhm1GHCjytq4sLuCXNDCVzZ1MeA0ilp2cD3gydxiQZDBxi
	 Sh0pWiYU7pHTWPUQRjtHaJ0sjxtdBPc0lSanjOh+xU671FEpe1YxNqNws7Ke21YZU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Dl91K8/Pl5r/29QH7nIlbAULaWVNA4sWvDhWkL6ksDo=;
	b=i6evr0de3YhqUr0JXfs9OR70MY1HLXjAi87JIJrtXJ2WfXxnMIs5sBGbIDDWMCoJO+UR
	 PyOM9YhgRJ+hm2Bx/ocLGBop3t7DOA1658XRwnvX/KIP9mKujKcgV3qSs88i/JjWftrc1
	 24NQPopezzoOQCCgCdNm/SOj+QuLyRXtsDTZ6p0JMjY3bInSW2b39HLW+iYQhYBBW8hPx
	 X4wnfBPntSa5GIofo38R0w4px1SAgoAqPDm3GRpdVtyfrQJ2LKPCvD6VLXZW4vzmP9lEC
	 pFij1/8tWY8dY/DJmBOOuup6NZhdyk+ofF6bTOIuUWmeflSOqaUfIJw+j8wQoPkcxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6e5TOoz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AA3606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6e5TOoz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so3263905eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399221; x=1798004021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dl91K8/Pl5r/29QH7nIlbAULaWVNA4sWvDhWkL6ksDo=;
        b=H6e5TOozZRvba2npf/tVtAi21FMU2NU4TC3v/ctWuxXTYBuZbEVKQYOA4MJxGd0Znb
         l9ZQKSOXwukRBGDA2NM312EiwMC8GFQ5jE607QzV730U+HoT4ZvxPT8hhZ9lFCZ6Gibz
         8YlE1cNm7o7gUyjxBMx+ExwQClD0q4OfDQLRn5/EZIhYq5xeBveVxWb4aTvcVfUdBo2e
         l2DyfSKvuiaMgya3a4xz5Rj6gFuehq0I164Wdfcfsd0J4lbkpvwGadqhHdBID6d4zrkR
         dCFFRZ5MRY5RCN9MXnmHcZJXuhb3M3+gmopU5O2wwrmhsaQz9Jiiw+bSH0L/NRHUmeXr
         zWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399221; x=1798004021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dl91K8/Pl5r/29QH7nIlbAULaWVNA4sWvDhWkL6ksDo=;
        b=m6QAy1FLn0HL3MoS1BJHndTpAhgpPQLgC8zEHIKnL8vok58TL1oEc4skVRZo+XMPQN
         7nRyvtg1Pn3hDw/sdBb/TdpcS3ctvlcQiJV1D0yCY89U7GtgLGsvRGyyvDE0Ydls8GAX
         G8QVIMjN/VZfk5tKoN/+U40aZa7QffM11HSVS1NvpayVWShH9QxOcs0ExxsAzkw2PVN8
         7B7Zncae+1M++VBOHRepZJYlShc9ve0yeHt7NPF67ZsoPytfsf5zN0SURPn68lFdEo3Q
         q5WU9p71cCN40iFQhAvPG/WTtGaLosgqVvwB4vE2ZXtn62BX1WFbC7t7P2f3aHLg/Uzp
         M7yg==
X-Forwarded-Encrypted: i=1; AL+hErEvGIWQ60kt80vZNMgGZZ7sHh3CUrPllOrYT1Zx3ghU1+ctkNcEBKso7WFKDfAcGFAnFo8r/1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaMsCQYYvCRLWXOPt7/o6WzQUI6bYPMsbS+abNTWANO6TWIbZP
	/LJ8PKr/nvsvNeSq+8CRr6DHNS/i6kPkH434lJDIyGWfpzvOEDXYwfaz
X-Gm-Gg: AZFdTZfgviUBDZavEkL+HuCa3i0V7g758Vg/2QMQ9dLDlsj2YDC6ibwhbY1HP6hae3O
	d9C8/F5En0P/ImZBeBAzeNjHGMrsh9meXXw6MvRAZrBGLc/s9Sl8PuBJCDP2S6lOisknlXbxfD9
	gzXs+ohK1UWjdaCbwmFGcM0u0vq19qG6uiPiOHLm1bEph2cnYb44b8PsIinubefnI+ykHQleB9C
	QtnqWlsw5I5GcWkfzsZIRyOp0R1quOTDHApn+XJLeoop0h8UHyWtmZTKfvOZS1zCLaAZNM+qmix
	aqHpU4HLeHg2CtQR6N3ecLNMaRPz5locmQtrRbhjWAlzR1c3fJ2yjEGG401493G+gDLCY6Gvsbg
	6nOu7eK1khQtifCRJB8waXHmJDwldVF2xUN4WLt/nO8/c5WM1gW+mEA9GfErTusW2HEsxK21bnl
	INTXr9v8/CYNahkhG6eYVFjlJYFh4Z1Z66d6vc40r0s220yw7RBf9t2Aha8r0NnVhT2/CahC+Y2
	JScBNUpxJPzpxHVQuvf604/QS5wpFSAToPzcDhbjXpSg0zRd1K00CiL2DkeRBUAD9TSLUIuxFl4
	NGU+RA1Lt0VDRigGkEZv6QnD0w45rqJpPFfaRYlqeW49D+vXUVg=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr1002252eec.15.1797399221260;
        Tue, 15 Dec 2026 21:33:41 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:69::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm9197729eec.25.2026.12.15.21.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:33:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:33:32 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>, netdev@vger.kernel.org,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: Re: [PATCH net 1/2] bng_en: Linearize TX SKB if the fragments exceed
 the max
Message-ID: <ayIirK8Td2SP+fbc@gmail.com>
References: <20261211080403.1140438-1-mmyangfl@gmail.com>
 <20261211080403.1140438-2-mmyangfl@gmail.com>
 <ax99trV7tZfYUJWB@gmail.com>
 <CAAXyoMP_f2dhM5zRAcuN3TGXsz6njzR9WVH6LDCj5HrfaQjU-g@mail.gmail.com>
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
In-Reply-To: <CAAXyoMP_f2dhM5zRAcuN3TGXsz6njzR9WVH6LDCj5HrfaQjU-g@mail.gmail.com>

On Mon, Dec 14, 2026 at 07:36:46PM +0800, David Yang wrote:
> > [1] https://lore.kernel.org/netdev/20261208054141.95947-1-narcisav.kernel@gmail.com
> 
> Thanks for the background. Given the relatively large scope of
> changes, it might be better to fix it in a separate patch, or I can
> drop this patch in favor of your ongoing attempt so you could fix bnge
> as well. What's your opinion?

Keeping this fix sounds fine to me, the pre-existing TX BD length
issue could be addressed later in a separate patch.
