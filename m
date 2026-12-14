Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219421;
	b=dcBqrVu5o5bWINtmS4fcP8ZcZG06w+uivMLFvbnbi+XzpzTtELy24TPqySyuIQoGUsG8
	 K9glIebSOE0yw/0nTCI2Fx13qfIbkVdvqtuK2+e6kR6GwGmRFsKb8tZNDJOiYkC0fiMBo
	 mSWu+bhekDF4z44PiNdwR+MuGo6qsuinmygSN5rcERZKSNMdI35ZajNASmgmdOwyNJl3R
	 efE6fKjMl9nnW7nrqU38czPkskOlVabKTRbMig50h4HuelklZChfjwDLUW/WByB2sRoxO
	 D1vee694xVeRzjsXqxlxn+DLF9N5PpzNjN4YGoHzKrPfK1xHZbRDAFxfigz/g/GfS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=suXFM8+EeHeGkSOU2XdMs6B1zI/B8zXBoCG4HV/a+Es=;
	b=qnesRSczGpjaTi7JGfe69FjvtcuEzZBibJmeKDEe691RE9XCB3qBMHdtOeHd2E+O4Qx+
	 U4MlBdZ8611Xgxu5aCoDARY/ccTL5jjIfw1/OovmQy+Y94/gkUU9ZjNQKh4D0JM37NSu1
	 3JzKTG8nlS291XGoWSAT+wnaX8VXkUXkFVTZcpTly3xekKbjxo+g95xfC1lu5jgOmUFQN
	 7rom+Mk8BydAFeeiUN7Vm2niq598ZYgf3JVCGip7i4gbVwV/6eiEWXOGJus8F6Sd0PNHT
	 A6A1TO7CXzdUGXshVLrMhVdCw/5vaiq7FXb5CuTmltaduER184/Jw2uQwu0nO1SsAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W0NLGV+O;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1D5606A31D;
	Mon, 14 Dec 2026 03:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W0NLGV+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=suXFM8+EeHeGkSOU2XdMs6B1zI/B8zXBoCG4HV/a+Es=;
	b=W0NLGV+OiPQyRcqmA1789xl9qPhkReAqffiSyxC6+tLFvN0ocg376PU0HWtEQX
	VHnsdcKzy6vZzG/0/wyVWzFz7U4byrxRKbJi9L88cjhTPeYn39LF3RtJQUIv0u7G
	btHCiyj1W6aM/Lo1AVQZ+6yzEYUJJ5b+dyHZYLZuZNaPY=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBXmyspZB9rsGlXLw--.53582S2;
	Mon, 14 Dec 2026 11:36:10 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH v9 1/2] bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support
Date: Mon, 14 Dec 2026 11:36:06 +0800
Message-ID: <20261214033606.2230-1-zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179704764848.3231.3739526086539040596.b4-reply@b4>
References: <cover.1796868087.git.zwq2226404116@163.com> <a76e20e604d3a1078083b10659089bf988ed6576.1796868087.git.zwq2226404116@163.com> <179704764848.3231.3739526086539040596.b4-reply@b4>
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
X-CM-TRANSID:PigvCgBXmyspZB9rsGlXLw--.53582S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr13tr18WF15uF4ftry8AFb_yoW8JFy3pF
	W3JwsYyw4DGw18u3WkX348ZwnYvws5CayDJ39YgryI9w15JFyrGF48KF1UJr13t3s7Wr4j
	vayq9a4rCa9xA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUtOzsUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9ArFHWsfZConmQAA3i

On Sat, Dec 12, 2026 at 09:24:08AM +0530, Manivannan Sadhasivam wrote:
> Why are you matching against all sub-Device IDs? Just use explicit IDs.

Hi Mani,

Thanks for the review.

For PCI_DEVICE_SUB(..., PCI_VENDOR_ID_ROLLING_WIRELESS, PCI_ANY_ID) on
QCOM 0x011a / 0x0309: we use PCI_ANY_ID for Rolling subvendor 0x2099 only
when the MHI channel/event layout matches the existing MBIM SKUs. New
Rolling modules under the same PID that reuse that layout can then bind
without another pci_generic ID-table patch. SKUs with a different layout
(e.g. 2099:1502 QMI) stay on an explicit entry listed before the wildcard.

This follows the same pattern as the Foxconn T99W696 entry in this file.
If you prefer explicit subdevice IDs for every Rolling SKU anyway, we can
list them in v10 — please let us know.

On Loic's v8 comments (for the next revision):

1) Merge modem_rolling_rw135r_config and modem_rolling_rw151_config into
   one shared controller config (only EDL path / mhi_pci_dev_info differ).

2) Keep mhi_rolling_rw151_sp_events separate from mhi_rolling_generic_events
   even though they match today, so future SP-only event tweaks do not
   affect MBIM SKUs.

3) Use PCI_VENDOR_ID_ROLLING_WIRELESS in the PCI ID table instead of 0x2099.

Thanks,
Wanquan Zhong

