Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027735;
	b=g6CSIXCIYLHRHlw9xt/q8sZ2O9o0VJJIYj+F5+qoLbtiZR87ThthYnLNWJ7lnfsAJhku
	 4S8YJX1mWhNql4rPZ+dD2NPdOY30cnEK2Ih2vRW5uHviVAMal0ff8fkP2OR7Zu3aMLLHw
	 KAHTRg/wRsySMTNFsUnuD2Lvo2eJYnVmAfhYFKjoQjTKksuU9LoJKfGG1C083xsS9EAdF
	 8aUDxjtZIlsw8II6S9WSmVBnX7b4FK3CsgCMMx4AGZDCXGobnHgn+U9zNgtY4V4yOoPFq
	 y9NlrBpaiH52Tlvk36oe/dOIgR4vRAwsIZS7UvId6QbPV9i98Flg7/n6iEXPYcsPf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027735;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=z+eY7JxwUtpUveFvU8jsZyVBZpkf4ak3Wh4upoU/YMg=;
	b=HEo+sV45xCyPiwKTXKhc5khrVKGXeUgaJcrmXu6fsJZItXkDbGz0ntrdGdz1s0YB9IuX
	 HxPbqHIHu6XLwsVF2PCm7b5hCBTGocFe9bgGYujJA9TR3bxCqRHkYgTH+zvy7QQPwzYp7
	 mASUo7XOsZYwoslgFY9HC3UZ3aoSC0ob0w4yVZnW2skgiXZBdimnqcJO2KXlvG1iNdbLE
	 G5Nlzfir/v7uxPZzZUh76VglXl9g67rPJzIG2c779Do27k3oBJ1c+x7bOJCINCUsb5vzh
	 EoPl7WUaoPdOERASClKQZhIXNxVrEtNVa0zctBY7TUj4t7xv0L4XAAwOGw7bixoffzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Eq6FN2bL;
	arc=none smtp.remote-ip=198.54.127.133
Received: from out-2z4y-a133.jellyfish.systems (out-2z4y-a133.jellyfish.systems [198.54.127.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE27606A337
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE27606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Eq6FN2bL
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW402l6Mz2x99;
	Wed, 23 Dec 2026 12:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027714;
	bh=z+eY7JxwUtpUveFvU8jsZyVBZpkf4ak3Wh4upoU/YMg=;
	h=From:To:Cc:Subject:Date:From;
	b=Eq6FN2bLoHUMyQ17wn6jsnyRPz5GLbGf1zZ6b8GH0AtLh00MWFCfL5+C5A6YoLstf
	 ccx+lLboMgEZ9YR1ErNGDT9y0U1fL5UTIwmyKtmXzPawJRJeMGqd8YBJCEUsx+xLc5
	 Fnw7++mlQwoypJyFIgtr8UeazveWB14csQxvVhJxYaq8BPebqT7nQ8rAxhVDL4uRk8
	 Ft4tDbN1HEb+UwEF5sU/5qs8jdStMxkvfrx2Tz/KEGF7Vmcxlv62qkDP+EIbVT3mRd
	 lEg/xA9LnejbqmUUyBnq4dcK/C1zgQ8rwcqYO3kvFSelNQZDBfdHfHvWF051FILSmc
	 stgt6MYpWhuOg==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: christophe.ricard@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	kuba@kernel.org,
	michael.bommarito@gmail.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	poeschel@lemonage.de,
	willemb@google.com
Subject: [PATCH 0/5] nfc: check received lengths before reading packets
Date: Wed, 23 Dec 2026 13:08:13 +0100
Message-ID: <20261223120820.41792-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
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
X-Envelope-From: github@ilyasm.dev

Five places in the NFC drivers and in NCI HCI read a header or a record
from a received packet without checking that the packet holds it. Each
patch adds the missing length check.

The checks were exercised with KUnit under KASAN, with the skb tailroom
poisoned so that a read past skb->len is reported. Nothing was tested on
NFC hardware.

Michael Bommarito posted bounds for the pn533 autopoll record walk and
for the Type A nfcid_len in June [1]. They are not in the tree, and that
patch's usb.c hunk no longer applies. Patch 2 here covers the autopoll
walk, fails a bad record with -EPROTO and frees the response. The
nfcid_len bound is not part of this series.

[1] https://lore.kernel.org/r/20260618025953.1878757-2-michael.bommarito@gmail.com

Based on linux-nfc for-next, commit 5899836fd02. The series also applies
beside Bin Luo's skb ownership series and Joas Antonio dos Santos' HCI
response series, in either order.

Found and written with Claude Code.

Ilyas Mallah (5):
  nfc: st21nfca: check NFC-DEP frame length before reading it
  nfc: pn533: check autopoll records against the response length
  nfc: port100: check the length of TgCommRF responses
  nfc: nci: hci: check the length of the create pipe response
  nfc: fdp: bound the parsing of the CORE_GET_CONFIG response

 drivers/nfc/st21nfca/dep.c |   11 +++++++++--
 drivers/nfc/pn533/pn533.c  |   15 +++++++++++++++
 drivers/nfc/port100.c      |    6 ++++++
 net/nfc/nci/hci.c          |    6 ++++++
 drivers/nfc/fdp/fdp.c      |   11 +++++++++++
 5 files changed, 47 insertions(+), 2 deletions(-)

base-commit: 5899836fd02784ca8a42e80c40f371c18aa60194
