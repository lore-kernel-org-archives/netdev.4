Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697828;
	b=NjGVYTIS7HRnkhpCTySVRrmUd/Egm2obggexIuiY6efnx6CaFECnY/SwUOXcoTKgjYso
	 ghHKZW9NyHYPvQ3MtwZBIbDNYb+9OaVcdgYkZpR5yzAqHMoAi78bKI/ifMqcM/IgJB3rt
	 PWaNU5IEbgDtDn4HBwZrlSr4OoevsZaZVwYiRodo+YO8bXQrXnjPx84tYTwMJAjHai+ne
	 RrnvGDMf+UpUd0xOZJshuL4kNSvgvlel0xQHFdTiTxgfP5iZJsHxet0znlynA8hY/JsZv
	 abCamwyOhnjBmnPLtFa2RF+C+76WMeVg/IgC+GKcJb+aBsZEm8ucSvd+4gewqcj3mrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697828;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nAExnb7HncHfHhf57oaxmOGU2lu5rB19ESmeoM/FUwM=;
	b=034wjXODYT3z6ZffEaVe26Gj6AyRceHNf4w6VwU4+yH1X42uq+I2DKCeqGBsDZHPxrc2
	 TmaKm5uBnOdS7bd+BsZGecegjmZGMSFnMJ8r/KBYG20o2JiyNn0A1i4FxkZMKWqZTRd4h
	 6A1xAyJ+6TSMNob/giGe6iQXwYJaZIkt05B7pT20H//Qk783v4v7NjdLBq7dVvFNv6N30
	 oPMKcqO1odCCjrlJT+JHN2jBT49Ihdj4gjL9XozBMUrpBIXk3NLHDIhjVl2B3yJ6Gllxm
	 xe1al11xbBsmRLfnITlnpIS34+or0ZPwpVw74avE0upFNSta8ipcSvlvq7Ydd/dXVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fh4t4ifq;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47F56606A6BF
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F56606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fh4t4ifq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fh4t4ifq7pZsVbxXtUEMyrUwIgcnXMye1112wwyxrLaT00NakDWoflWF2u0YT1fwN3b3rXPOPTUfM
	 8zAwIUZ/VSG9buEKs+UZoqRqGyTF5DByra1rau8uC8HcEkYg8XQ3XAf+ONaYrGhCQICmRZ4ie8b+W5
	 0Lq4BtfokwIBy53M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b176ee1b06-8d6f3;
	Tue, 08 Dec 2026 10:43:46 +0800 (CST)
X-RM-TRANSID:2ee36b176ee1b06-8d6f3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b176edcf77-13ebe;
	Tue, 08 Dec 2026 10:43:45 +0800 (CST)
X-RM-TRANSID:2ee56b176edcf77-13ebe
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH net 2/2] vhost_net: drop TX packets with a bad header in the XDP batch path
Date: Mon,  7 Dec 2026 18:43:37 -0800
Message-ID: <20261208024339.10809-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB10251EA8AFAE703FF475BD621E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB10251EA8AFAE703FF475BD621E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

[Resending with the lists on Cc, the first copy reached Jiaming only.]

On Mon, Dec 07, 2026, Jiaming Fan wrote:
> > +				pr_debug("Fail to build XDP buff: err %d", err);
>
> Missing \n?

Yes, I copied it from the "Fail to send packet" message below, which
has the same problem. I will add it.

Sashiko also pointed out that the vhost_tx_batch() call before the drop
is no longer needed: the dropped packet is not sent, so there is no
ordering to keep with the batched XDP frames, and the flush only adds a
used ring update and notification per bad packet. I will drop it too.

Both will be in v2, which will be this patch alone (see my reply to
Michael on the cover letter).

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

Thanks for the review.

--
Haishuang


