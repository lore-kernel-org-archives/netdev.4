Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880865;
	b=u6+NPPjbEvoJKaGTczpYJRZoW45Z9OI7UVM+lsXmT8ArJ9ptWJoo14+adiRDHwDZer/8
	 taikUVlg6/7lNT4D7bWCZG5y7da7MI91WWEzBjwS9iUPUE9Z6l9hnDljVaJ7vMqQzm7cF
	 TUAkb3wNXZJpq65ZyN/AhBPmEW5UYkBmxmCdnBZlJ2qlTbuB2ONGeVfaV9Nuib9d+g5xR
	 X75fXNqaL6D9+6aP4ZoUJNQKwUwCQb1oRtwSek2aRnEdBamS0sRjHf6tgrFSYt+zHIjtr
	 t3aXQxdPn+1k2oJsvCQighDvBAi6zco61ItanoxjV04zGZ24rIbPIAWwML/hdiZz2AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880865;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BCTDjMDoQw+XRXCClwLZnEc0W+xuHNJTb7X+76UT6p4=;
	b=C4C5PUN9e5U0+CgUK1pEhKDF8O16J2QhpVELZB+eVUwOrzxnm4CTznMrBo00XaoFquEi
	 d6iKcollCGRQ392J9y/vsXp7XlsYve1eu+RN+io2NVAMAdtLRG/eQQMCfVWwzq0ioQ6SE
	 IYHm9nHJwCgkkErtjiZrPrQCznJQ3k+aDCcLS2cJSUwuFrzuOw1aDpQ7tEUHG9JYcmIwV
	 /ZP0C/Yftvxb+6YymDlAFGJIs6MhrhPIOM5Kc0M102qKah7EJxszVgMQkUPzKeMOLxiNy
	 KRydgnwAwMHuQ9I/b4jJ7DSVOtkqjnSOtz7rXkuMD9MOHVoGZG6fLyngQH2csG9FE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N3nhrM6C;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D16F6606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=N3nhrM6C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=N3nhrM6CN/HiK4NO6CKq5TOKTGYTNdYZwwqJsNkN5+jupEHV7EsQedJu8dhxYFuaVFrSJsxNGt97X
	 z9VL/ZhJSCChw9NwX9DGc9L/SJcEGEi5xfIVd1G3lj8B8F06i6p/fgSAL5BtrWp5z5QFS1iZJK/YL/
	 qRzMxUf5VFJHd3cA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b38be5945e-9b77b;
	Sat, 02 Jan 2027 17:07:38 +0800 (CST)
X-RM-TRANSID:2ee56b38be5945e-9b77b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b38be4fc48-358f8;
	Sat, 02 Jan 2027 17:07:38 +0800 (CST)
X-RM-TRANSID:2ee76b38be4fc48-358f8
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH net] virtio_net: check for control command completion
Date: Sat,  2 Jan 2027 01:07:25 -0800
Message-ID: <20270102090727.142657-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
References: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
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

> Require a returned buffer before accepting VIRTIO_NET_OK.

The status belongs to the device until the buffer comes back, so the
driver shouldn't use it before that. From the code, it matters most for
the VIRTIO_NET_CTRL_STATS commands, where the driver goes on to parse a
reply that the device may not have finished writing.

Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>


