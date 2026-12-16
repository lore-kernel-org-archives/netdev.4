Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445826;
	b=VdUh0/NSJrMf/RQQJMviDuv+VofmEPeUOcMFnYo4CjGslqvk/21BRMiAyYD0eCy76wG5
	 F9Z/+6pVapQLBReNJDy17FRA49iqRdcXMOxDY3VePp+wljL8o+k8Ce7KxjMvjPTUOIhv2
	 t39AWn8Ab2rY3eTRYRCIB9YF/xfj0QCU3/L5/MDLM7bHlFQpYFl9lkBDPDExKL2FQdXM4
	 a3jAkAd4Tn+wfgpROtuCd/MjXuG5Y9Yyz1ddn/bgX+RwJLdtTzyTVs8fdskJdm30N1bz9
	 0Y+Ex+/oBytwxnSS07i965/PZc1Fu5QKeaG9kO6XAXwlhfLwG5PFammLyD1PV6+1iNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r1W5/vORqeLSR29lyfv1x3/0GlCnTiqYskgdYvctPpc=;
	b=kf++l9RJ/jzlW8EyxwEAk+n5e0IrCEz3rYAa/h4H+/SoDNEocWl+Q7Lvw/+4QzZI/FbF
	 qu5lDpUaETAIM9XU3NTiSXT+uUNW6Sxi0WbnZXvNaKAKTZwhnpTDEwgcC2y3INiXwMpuW
	 VfxB6cYFTDSKNzRBqsg5Md0Sd7ze19eY1DV5z13tjqfuKOWi1a0jlSIUL+TfQdL/k48Xg
	 1ad1+TSd5lvROPg0CuEpA6TXP/5fqhjwFMgaWI6ry4Kc7D9vnTA956qy94d8HqcMCkyaF
	 J0YZiZNm5TyrYVHnn8LQN4fvyBlh7ydk8m3QxFemsVN6co1LW+t3hG+w4KSlGzdcRog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UecDPS;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B33606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UecDPS
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5361e313e63so21495881cf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445825; x=1798050625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1W5/vORqeLSR29lyfv1x3/0GlCnTiqYskgdYvctPpc=;
        b=F3UecDPSECv6DoP7qpE/tHnUvmSt3GAm1wv2AsEXxt8AYYFCO7kgHztZBSFPFggNeL
         4ExhqMDU6bizJQQQ8eNVXM70J+Xm82Xj0O76vzlDk7CjLDGGL5Yfp2nMaMKV/MLRMZ5N
         IWPPXeHGQ3YniYym8NBEUrCm4xGUSCc7XZKmL+pB1ZIxuGF6D0Zdblkm9cMQN/BKgvMU
         mmBhE1oh8f3zscEoSeAxBc9Q2NM5knWyO0aXuBdjyGRe4sCPHy5Qy/D9ku543aRf+maK
         0sgvkrifQYIyOy58EyihCKT1TzJ7fUmh1a0W6nQ4ZVUtxfDR6ge8SWEoB3eRoi0D0FNk
         3JKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445825; x=1798050625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1W5/vORqeLSR29lyfv1x3/0GlCnTiqYskgdYvctPpc=;
        b=dQr4ITJa2iX4FI7XK5EYUCHyZjNCt+ru5SPkl446skAtY0cSsXjDzEcjcml5jwfTDR
         at3KSg1sOoPN65UUo3Fq0MqZ84PTmM/22Cb7SHmRioBxNgoAMTTBp15xDyLEtC2pFIsw
         YrgkPcaPqjcu1v1gE5cJ+Dw+dt3bul/OU/KDJqs9tvD9AZWCn+3qdvVxrTC/UMKrFJiv
         NCJdK5IxbGUG/xcNs6MxOffUs/bO4hgoNM1eoEq0GAzJ9TGNGE0ZNAuwEXaVzlTBftfJ
         Ie6IWjJ87WFlsRkHwVHtdM1jxV7D1LkuL7udbJm1m7pyCjrBACTfpbpgYTZFctIDsyRr
         gXEA==
X-Gm-Message-State: AB4q+uHSnSL6Lp8tNdQ1fS6sSbZvyLWct2rM/FfeiWaFaIHAHimQIqwz
	IZ7ur281CCMQvirRfUp33A1JNfaESwhiGfBkvnP8g/4VWgdbWiBwpYlgHMkpCq/Su2SIWKam
X-Gm-Gg: AZFdTZdtRp16GPomyh90CxqV9U6trm1TMLHCvJd0DX8bs7z5tYhlIWGNT7FmWJydS+r
	y8cbhaJIA3oUmpfZ5eGJTpki94wpdmTUjIrjYsqR6h5eedcy7klIL3pJL9C8FWKQRuY3hBiNEe9
	riH+TSWWUYCc7xOgix5+mwjo9mnSlFXzSumKCpYLoEuPhwHcNaYuj6sAFKuhoHn0cL+1bg9ntxv
	3uBTZt+PmOScvRSxHdI2XUR0zqd674TZBCD7pFgG0gCi1nM8piXOeqi6TT9N8CPgfrWVWjviJoy
	aTh9dGsdB8XBIa6ldIjhpa2u7yFMp7lNjitjLpa4CM5N66/gUSilgPEivh3uoxH9tZ6VFXDCH+q
	jzYa7wgC2QphWiGu/bZR0mD05O+pu8yEHIvYc2zWwkKsBPID9f+gMC17gzjuzpwUVm3hXdyfXLH
	krWo8AgMqLI06tCX+yiCZ9vm/I/7b1l+AME9VwfEf4ock52UVwcyemPTtOrqouOyFQW46TJF8U4
	sgADWQyM6Tk+st5hSVhZNC9kipR1DWlxihVEamkDftYeJY/1YhkaYR84w5hkRZb6Ud8iQ4CpyC2
	ntbHTomM5AyUhVbCa9MnUAlaQfLN6YtLwBW75+6eLKjVfvTthCfRo0MYIvLzOIGpp8BFmw/DyZ7
	Ss56NxtHgE/Nf6CVBE+whYn3eng==
X-Received: by 2002:ac8:5a04:0:b0:55e:61bf:b64d with SMTP id d75a77b69052e-5603dd14eb5mr63624971cf.38.1797445825314;
        Wed, 16 Dec 2026 10:30:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e34sm24736331cf.21.2026.12.16.10.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:24 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 6/6] net: mctp: serial: add KUnit tests for tx write handling
Date: Wed, 16 Dec 2026 21:30:07 +0300
Message-ID: <20261216183007.55-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216183007.55-1-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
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

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 293 +++++++++++++++++++++++++++++++++
 1 file changed, 293 insertions(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 02a6469205e0..c3b49f93c147 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -572,6 +572,295 @@ static void test_next_chunk_len(struct kunit *test)
 	KUNIT_FAIL_AND_ABORT(test, "Ran out of chunks");
 }
 
+struct mock_tty {
+	struct tty_struct tty;
+	struct kunit *test;
+	ssize_t ret[16];
+	int nret;
+	int idx;
+	u8 out[256];
+	size_t outlen;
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
+		KUNIT_FAIL(m->test, "mock tty output buffer overflow");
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
+	m->test = test;
+	m->tty.ops = &mock_tty_ops;
+
+	ndev = alloc_netdev(sizeof(struct mctp_serial), "mctptest%d",
+			    NET_NAME_ENUM, mctp_serial_setup);
+	if (!ndev)
+		return NULL;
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
+	dev->txstate = STATE_START;
+	dev->txpos = 0;
+	dev->txlen = len;
+	memcpy(dev->txbuf, payload, len);
+	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
+	netif_stop_queue(dev->netdev);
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
+}
+
 static struct test_chunk_tx chunk_tx_tests[] = {
 	{
 		.input_len = 5,
@@ -634,6 +923,10 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
 
 static struct kunit_case mctp_serial_test_cases[] = {
 	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
+	KUNIT_CASE(test_tx_partial_header),
+	KUNIT_CASE(test_tx_partial_escape),
+	KUNIT_CASE(test_tx_zero_write_escape),
+	KUNIT_CASE(test_tx_write_error),
 	{}
 };
 
-- 
2.43.0

