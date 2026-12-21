Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877579;
	b=WOjx1hApthI6zPP2mdY1E3Ya6dhqDoOO7LeXiciM5lpNRNZhz9ZXkW8uxT0TPCX3g46G
	 Hdpek6yxl1XDfU2rTHcz2vRPDKTYfXC7HlU7Ns/1+qOxOIzQ3Miae0gN6aoH5rFxvCch1
	 Ug5nTiNNwzbLWnq6whXMra84Ye8PLE5FhyDyCHEj//z2BYz4IrA+Ty7fE7th5qrMokfTA
	 VhRltVj9b9Cv9AeoHd/WhXej8NF/h4R+KLdbvP6oXuNP9TU1iH4cPsHKVez3muZyRNWlS
	 c1jcdjQ8N+ifhglLcE0X+mfnfluKA7l6l3EcuTDFFAmt/VsEAz4YNtIirwZE1BZKJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4lVfif8jgpaUBDA6bgCuVELpL6SyPEbs3n7h3NBnE8U=;
	b=CknZAfq0C9hW0WF9N/vLIGPIT+9tWK32P0pP9nFWkMtg0d7b80bFgF1ZxmPoYLvEXN0p
	 bVk3juw7Xu22IC1ICQwfyHYCaFB38eHo/sqi404l4O8Ymw4r1I46SEcc/2OZAHzYeLUhF
	 TMtDDLQgOW1xI7FehildvC4yMQQuO8LSMdWcIoJX0FJ0oO7IMT1UkFdSsm0QWpPxdOs3E
	 Uzz29JmAQ8YgcvrVciy5IQGn6wjACCQ/sZxSssqhW1mg/jM9c8yx6/siAs6DJdF07Q5Om
	 PDhm3CUeDueCShk7i1mSqkDRSF4pSrfuueroJFM3IE0cyAMFA+xJLwhHpliuxhbzzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oirAI8+h;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BF4606F9F4
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BF4606F9F4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oirAI8+h
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9247e3ea98cso15711776d6.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877578; x=1798482378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lVfif8jgpaUBDA6bgCuVELpL6SyPEbs3n7h3NBnE8U=;
        b=oirAI8+hhH6P5+wogOHGuzc1dNJQL4ZLKVvc1TZUbQVU4d9W4WjaJ35mNB5Du6ZTao
         6+QreIT4jQsNHFBHae0fjusyHc0l5wTGcdmXWqx4zn6+kpefzf2qkCZTh8sr9fTswRwz
         Ym8WEMMP2s3/UAAMnDKmHPyMaDMt7RSR2/nwj8YwBD8dFMlWo1NVuXxPwdutC/m0NvwC
         2Bx10loQ1CdQTdFhm+SY3lGx0QSgguIf2zdoD/Y8XgAWDju4Xz1FXC/lOtGlIP8F34oM
         zl7EEMHVCbFL1s/AiAXd95Eg8oDSEhrzHv+/SBJewJvzZ/czuTIC9o8rbJ767rkFsQJE
         uGIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877578; x=1798482378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lVfif8jgpaUBDA6bgCuVELpL6SyPEbs3n7h3NBnE8U=;
        b=DdhJKYaX5VksCjHkj7C4Lz0Cwo87q4/Jceoo8MqUDIGIT5rXJbMFFVn+KHDo8b6cIN
         N4FDLshE9w6QurC+SQMjheiuiSWgQ7cwwJl5M2ifIZshbiyxdIGSdao3FTyXYMmxsuHO
         FNs0++zmSun4hmSv0JWRF2Wtm8q7AvLSzFrGYrCBNmPA4KmA0ND1j1JKVE4pvV/LngJS
         e5ky+1xLlHn6P3fiiY5fNl+XyquE7jMGomB1IvmiE3YkB2+iSOIJApjMp3mYk/pBQEy2
         Rd3y9bY4Dvy8iomh74qorfmz+QUwvCCdvL8wgMnQEFrftNGgNfS37T709o/pJ+854UaJ
         4/xQ==
X-Gm-Message-State: AB4q+uEfVbkDrbkumXPbn0L40vjixpgroOhWblCKPeiVTSyZybyLvQEM
	avCdhaZF9TcUbvjZSzPBzDWq0xJGgDwqfeW6koA6IOFkYjobvZkv22FN
X-Gm-Gg: AZFdTZeoB3ruAafK9yhNrdStdKo0LrdF5gdUpC/hZ8HEECIPri0qJq9wKbxJahPVBIC
	VLVWZ043amSiY33XnJ0MdtrtGLsXPKcOovEZX3DesK9/TClzANGWzZi74xOAZ5yg6t2C257XF5s
	T18L/sUNlUXoZo69YiLwr+kacWKrmk9jVYqk3UngG/vvTpDuu09nCiU22BVL6rLBsupkakAUkbJ
	YuUJ77rafGNLknl5uA/Tcy1uL9zYhgb1elG5nHcnS5VOeWC723+WueKaE11n93SDqE+AEZrEaYb
	gUo8mInAPUrBlIQrJBr1ALjPuks84Zgz+5Uw2zea4sBP3fAnfOxolERQrTycWCnsX7SL/SLqZTD
	oZuIntUeGarYS4Hmwe9QQhPnaUaXcJWp1x3lF2ew1+pT3CU+xS7dFpMJhgNS8eCVK2wcnrjKDJJ
	8tccX6rrzWe2zqlCO+lBv4GesXMLEQ3VJjQ11QnKPjLk74XUkBZIXNtOJ6wp32NDUKQJw5l+80G
	s/0AaHvTPY13sFg0B93BJ+aOJUYePwJ8AOUchWywVUsyknTxV63kB0ip1LdBgHG6FIfRI+s04uw
	uLy0DhQiDbEYLAHSdBm+2ANEgy366cmIoPXi3hauKRV9pESsKXT3n5nGU1cAkv9j6d9lyzl14kV
	bgiRgKtINx7TypBNDjE/bOqqVlA==
X-Received: by 2002:a05:6214:ca6:b0:924:7940:6ed0 with SMTP id 6a1803df08f44-92479407421mr142123796d6.19.1797877577962;
        Mon, 21 Dec 2026 10:26:17 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm59553836d6.6.2026.12.21.10.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 6/6] net: mctp: serial: add KUnit tests for rx/tx handling
Date: Mon, 21 Dec 2026 21:26:00 +0300
Message-ID: <20261221182600.50250-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221182600.50250-1-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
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

Add mock tty tests covering the transmit state machine when the tty
write returns short, zero or negative results: partial header write,
partial escaped byte, zero-length escape retry with FCS accounting,
and write error recovery to idle with stats, wakeup flag and netdev
queue state checked. The tests fail before the TX fix patches and pass
after them.

Also add an RX delivery test for a valid frame whose raw FCS contains
0x7e and a test documenting the truncated-trailer boundary behavior.

The test device uses stub netdev ops instead of the production
mctp_serial_netdev_ops, so registering it in init_net cannot expose
mctp_serial_tx() and race with the tests' direct tx_work calls.
mock_set_frame() stops the queue before updating tx state under
dev->lock, and mock_tty_write() records an overflow flag instead of
calling KUNIT_FAIL() in atomic context.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 343 +++++++++++++++++++++++++++++++++
 1 file changed, 343 insertions(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 9cc3ff4acabf..78cca968365b 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -615,6 +615,344 @@ static void test_rx_delimiter_recovery(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
 }
 
+static netdev_tx_t mock_tty_start_xmit(struct sk_buff *skb,
+				       struct net_device *ndev)
+{
+	dev_kfree_skb(skb);
+	return NETDEV_TX_OK;
+}
+
+static const struct net_device_ops mock_tty_netdev_ops = {
+	.ndo_start_xmit = mock_tty_start_xmit,
+};
+
+struct mock_tty {
+	struct tty_struct tty;
+	ssize_t ret[16];
+	int nret;
+	int idx;
+	u8 out[256];
+	size_t outlen;
+	bool overflow;
+};
+
+static ssize_t mock_tty_write(struct tty_struct *tty, const u8 *buf, size_t count)
+{
+	struct mock_tty *m = container_of(tty, struct mock_tty, tty);
+	ssize_t ret;
+
+	if (m->idx < m->nret)
+		ret = m->ret[m->idx++];
+	else
+		ret = count;
+
+	if (ret > (ssize_t)count)
+		ret = count;
+	if (ret < 0)
+		return ret;
+
+	if ((size_t)ret > sizeof(m->out) - m->outlen) {
+		m->overflow = true;
+		return -ENOSPC;
+	}
+	memcpy(m->out + m->outlen, buf, ret);
+	m->outlen += ret;
+	return ret;
+}
+
+static const struct tty_operations mock_tty_ops = {
+	.write = mock_tty_write,
+};
+
+static void mock_tty_ndev_release(void *data)
+{
+	struct net_device *ndev = data;
+
+	unregister_netdev(ndev);
+}
+
+static struct mctp_serial *mock_tty_dev(struct kunit *test,
+					struct mock_tty **mp)
+{
+	struct net_device *ndev;
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	int rc;
+
+	m = kunit_kzalloc(test, sizeof(*m), GFP_KERNEL);
+	if (!m)
+		return NULL;
+	m->tty.ops = &mock_tty_ops;
+
+	ndev = alloc_netdev(sizeof(struct mctp_serial), "mctptest%d",
+			    NET_NAME_ENUM, mctp_serial_setup);
+	if (!ndev)
+		return NULL;
+	ndev->netdev_ops = &mock_tty_netdev_ops;
+
+	dev = netdev_priv(ndev);
+	dev->netdev = ndev;
+	dev->tty = &m->tty;
+	dev->txstate = STATE_IDLE;
+	spin_lock_init(&dev->lock);
+	INIT_WORK(&dev->tx_work, mctp_serial_tx_work);
+
+	rc = register_netdev(ndev);
+	if (rc) {
+		free_netdev(ndev);
+		return NULL;
+	}
+
+	rc = kunit_add_action_or_reset(test, mock_tty_ndev_release, ndev);
+	if (rc)
+		return NULL;
+
+	*mp = m;
+	return dev;
+}
+
+static void mock_set_frame(struct mctp_serial *dev, const u8 *payload,
+			   size_t len)
+{
+	unsigned long flags;
+
+	netif_stop_queue(dev->netdev);
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->txstate = STATE_START;
+	dev->txpos = 0;
+	dev->txlen = len;
+	memcpy(dev->txbuf, payload, len);
+	spin_unlock_irqrestore(&dev->lock, flags);
+	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
+}
+
+static size_t mock_expected(const u8 *payload, size_t len, u8 *out)
+{
+	u8 raw[2 + MCTP_SERIAL_MTU];
+	size_t n = 0;
+	u16 fcs;
+
+	raw[0] = MCTP_SERIAL_VERSION;
+	raw[1] = len;
+	memcpy(raw + 2, payload, len);
+	fcs = crc_ccitt(FCS_INIT, raw, len + 2);
+
+	out[n++] = BYTE_FRAME;
+	out[n++] = raw[0];
+	out[n++] = raw[1];
+	for (size_t i = 0; i < len; i++) {
+		u8 c = payload[i];
+
+		if (needs_escape(c)) {
+			out[n++] = BYTE_ESC;
+			out[n++] = c & ~0x20;
+		} else {
+			out[n++] = c;
+		}
+	}
+	out[n++] = fcs >> 8;
+	out[n++] = fcs & 0xff;
+	out[n++] = BYTE_FRAME;
+	return n;
+}
+
+static void test_tx_partial_header(struct kunit *test)
+{
+	const u8 payload[] = { 0x11, 0x22 };
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	u8 expected[64];
+	size_t elen;
+
+	dev = mock_tty_dev(test, &m);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	mock_set_frame(dev, payload, sizeof(payload));
+	m->ret[0] = 1;
+	m->ret[1] = 2;
+	m->ret[2] = 2;
+	m->ret[3] = 3;
+	m->nret = 4;
+
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_HEADER);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 1);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
+
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_bytes, sizeof(payload));
+	KUNIT_EXPECT_FALSE(test, test_bit(TTY_DO_WRITE_WAKEUP, &m->tty.flags));
+	elen = mock_expected(payload, sizeof(payload), expected);
+	KUNIT_EXPECT_EQ(test, m->outlen, elen);
+	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
+	KUNIT_EXPECT_FALSE(test, m->overflow);
+}
+
+static void test_tx_partial_escape(struct kunit *test)
+{
+	const u8 payload[] = { 0x7e, 0x33 };
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	u8 expected[64];
+	size_t elen;
+
+	dev = mock_tty_dev(test, &m);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	mock_set_frame(dev, payload, sizeof(payload));
+	m->ret[0] = 1000;
+	m->ret[1] = 1;
+	m->ret[2] = 1;
+	m->ret[3] = 1000;
+	m->ret[4] = 1000;
+	m->nret = 5;
+
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_ESCAPE);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 1);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
+
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
+	elen = mock_expected(payload, sizeof(payload), expected);
+	KUNIT_EXPECT_EQ(test, m->outlen, elen);
+	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
+	KUNIT_EXPECT_FALSE(test, m->overflow);
+}
+
+static void test_tx_zero_write_escape(struct kunit *test)
+{
+	const u8 hdr[] = { MCTP_SERIAL_VERSION, 1 };
+	const u8 payload[] = { 0x7e };
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	u8 expected[64];
+	size_t elen;
+	u16 hfcs;
+
+	dev = mock_tty_dev(test, &m);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	mock_set_frame(dev, payload, sizeof(payload));
+	m->ret[0] = 1000;
+	m->ret[1] = 0;
+	m->ret[2] = 2;
+	m->ret[3] = 1000;
+	m->nret = 4;
+
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
+	hfcs = crc_ccitt(FCS_INIT, hdr, sizeof(hdr));
+	KUNIT_EXPECT_EQ(test, dev->txfcs, hfcs);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_DATA);
+	KUNIT_EXPECT_EQ(test, dev->txpos, 0);
+	KUNIT_EXPECT_EQ(test, dev->txfcs, hfcs);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_TRAILER);
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
+
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
+	elen = mock_expected(payload, sizeof(payload), expected);
+	KUNIT_EXPECT_EQ(test, m->outlen, elen);
+	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
+	KUNIT_EXPECT_FALSE(test, m->overflow);
+}
+
+static void test_tx_write_error(struct kunit *test)
+{
+	const u8 payload2[] = { 0x66 };
+	const u8 payload[] = { 0x55 };
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	u8 expected[64];
+	size_t elen;
+	int i;
+
+	dev = mock_tty_dev(test, &m);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	mock_set_frame(dev, payload, sizeof(payload));
+	m->ret[0] = -EIO;
+	m->nret = 1;
+
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_EQ(test, dev->txlen, 0);
+	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(TTY_DO_WRITE_WAKEUP, &m->tty.flags));
+	KUNIT_EXPECT_EQ(test, m->outlen, 0);
+	KUNIT_EXPECT_FALSE(test, m->overflow);
+
+	/* A wakeup while idle must be ignored. */
+	mctp_serial_tx_work(&dev->tx_work);
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
+
+	/* The next frame transmits normally. */
+	memset(m->out, 0, sizeof(m->out));
+	m->outlen = 0;
+	m->idx = 0;
+	m->nret = 0;
+	mock_set_frame(dev, payload2, sizeof(payload2));
+	for (i = 0; i < 3; i++)
+		mctp_serial_tx_work(&dev->tx_work);
+
+	KUNIT_EXPECT_EQ(test, dev->txstate, STATE_IDLE);
+	KUNIT_EXPECT_FALSE(test, netif_queue_stopped(dev->netdev));
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_errors, 1);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.tx_packets, 1);
+	elen = mock_expected(payload2, sizeof(payload2), expected);
+	KUNIT_EXPECT_EQ(test, m->outlen, elen);
+	KUNIT_EXPECT_MEMEQ(test, m->out, expected, elen);
+	KUNIT_EXPECT_FALSE(test, m->overflow);
+}
+
+static void test_rx_delivery_and_truncated_trailer(struct kunit *test)
+{
+	static const u8 fcs_delimiter[] = {
+		BYTE_FRAME, MCTP_SERIAL_VERSION, 0x01, 0x44, 0x7e, 0x17,
+		BYTE_FRAME
+	};
+	static const u8 truncated_trailer[] = {
+		BYTE_FRAME, MCTP_SERIAL_VERSION, 0x01, 0x44, 0x7e,
+		BYTE_FRAME, MCTP_SERIAL_VERSION
+	};
+	struct mctp_serial truncated = {};
+	struct mctp_serial *dev;
+	struct mock_tty *m;
+	size_t i;
+
+	dev = mock_tty_dev(test, &m);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	for (i = 0; i < sizeof(fcs_delimiter); i++)
+		mctp_serial_push(dev, fcs_delimiter[i]);
+	KUNIT_EXPECT_EQ(test, dev->rxstate, STATE_IDLE);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.rx_packets, 1);
+	KUNIT_EXPECT_EQ(test, dev->netdev->stats.rx_bytes, 1);
+
+	/* A frame truncated in TRAILER keeps the raw-FCS ambiguity. */
+	for (i = 0; i < sizeof(truncated_trailer); i++)
+		mctp_serial_push(&truncated, truncated_trailer[i]);
+	KUNIT_EXPECT_EQ(test, truncated.rxstate, STATE_ERR);
+}
+
 static struct test_chunk_tx chunk_tx_tests[] = {
 	{
 		.input_len = 5,
@@ -678,6 +1016,11 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
 static struct kunit_case mctp_serial_test_cases[] = {
 	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
 	KUNIT_CASE(test_rx_delimiter_recovery),
+	KUNIT_CASE(test_rx_delivery_and_truncated_trailer),
+	KUNIT_CASE(test_tx_partial_header),
+	KUNIT_CASE(test_tx_partial_escape),
+	KUNIT_CASE(test_tx_zero_write_escape),
+	KUNIT_CASE(test_tx_write_error),
 	{}
 };
 
-- 
2.43.0

