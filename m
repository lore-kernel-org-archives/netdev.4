Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406958;
	b=JUqo+84QtacD2wYtUc4Qt+QLHKEFwNRPhEpDJ+eHyUHa9fE+gbgC86h0pu6Eu5S7Guno
	 ZqMkuIo2AbsW6c55GFBb6TqrFku4+Hns9bzae4r/ZeRl1kLcXWSQp8iONIAqjlc2Jh/rp
	 FGO4EVhBB14iQYKVC93xGiPnGoYm8h4DA0Mf9bVbA8KQNyyBySIzRe+ELhayzHjdjtqHd
	 eSGhxKhnqtZJ73IlKIdjzym+fzWTRiCVVgJ8KU2Kw1iZm9QKhqHIJVEQEECJ+2BIM3Fkz
	 UZWvZQyYI/K1Dw8RG8qNlJqIzDV2U3On/v6T6/4B01pq3t7LzmOgu7Ko0JkaybmBJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406958;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e4Xv8A8UELKV3gTS8ifL1vFTcTYbm3VuIyFEvpbatco=;
	b=gXZtUhPRuzehtbU/S3g69KuwbnBEJ6FiDzmI115cxUExMikC89Ig06b45eqQ8RZNS0GY
	 XYptrSpp+OC0J2ANFYh8KNFZfijUtNIUT7Ag5hn31j5zTsY3/Ca9bRiK1qvekMbNmfzWv
	 mGGGUXGMZXEmhAugszMyaZb8HvTm9Q4PKnyQCPaT6V5ZfOdoeZ5yG6dTkGdqIHQf7k26B
	 7N9KD4uMmKIM1ZeSZGQLL3UiBfbHTN6K/37c0UPqBNmbKX0VJ7ojrGQqHp4Jw+khM7Wbs
	 fvwnLmSMETNuJ4UBp4e6tnCl+41XjuE9y89NWT/J4pmqEzPVHmOfFbFj+nNZKuLoD0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlpDZNN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD27606A33D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 17:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlpDZNN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2776E1F0093B;
	Fri,  4 Dec 2026 17:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796406958;
	bh=e4Xv8A8UELKV3gTS8ifL1vFTcTYbm3VuIyFEvpbatco=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hlpDZNN0n4hHEunFgnU1uo1xQ/2gP4I6xW5ff7GRp7LsmsU4IIYVW3CsITFH59ff6
	 /Nsv9TDYjRZO+C8O/Wo9CzNHZtFE6HjGaFfQM/NjrtvVerdHRYaXido06i6OqX7lbi
	 ElR+GFRBd0SnPCLhNTVM1lpC5dTnACRwrNJXpniNPiN0cSmlM+dFkyeq8VQKqykKY1
	 06GN3fgRRzWGeDtz3HB/BwFBZIiEt01/m/jWsQjC/z+IpueiXLxZFYomwq0X70xIjj
	 OrBRoVDhiBfYX1KuhKU5L2X1Ug4EOHQ0mXYJ46G8jASrx5IrqPu0avUVgLGwlQUjTD
	 DaqMeV3G+FtHA==
Subject: Re: [PATCH net-next v14 8/8] selftests: hsr: Add test for the inline
 PTP header on HSR
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Fri, 04 Dec 2026 17:55:56 +0000
Message-ID: <179640695669.3146.7235997973303065386@kernel.org>
In-Reply-To: <20261203-hsr_ptp-v14-8-1511ffd4c362@linutronix.de>
References: <20261203-hsr_ptp-v14-8-1511ffd4c362@linutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The file header comment in
  tools/testing/selftests/net/hsr/hsr_ptp_test.c (lines 2-11) says: "the…
- [Low] selftests: hsr: raw_recv() uses htons() instead of ntohs() for
  encap_type

--

selftests: hsr: Add test for the inline PTP header on HSR

This adds a selftest for the inline PTP header that the HSR stack uses with
ether type ETH_P_1588. It sends four sample PTP packets on the HSR device,
each requesting port A or port B, with and without a user-supplied HSR
header. It then checks that each frame shows up only on the requested
slave port with the expected content.

> diff --git a/tools/testing/selftests/net/hsr/hsr_ptp_test.c b/tools/testing/selftests/net/hsr/hsr_ptp_test.c
> new file mode 100644
> index 0000000000000..e2c2da56138ae
> --- /dev/null
> +++ b/tools/testing/selftests/net/hsr/hsr_ptp_test.c
> @@ -0,0 +1,496 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Simple test to verify the usage of the inline header used for HSR with
> + * ether type ETH_P_1588.
> + * The inline header has to be stripped, the sent packet must only appear on the
> + * specified port and the interface needs to accept a foreign HSR header and
> + * prepend its own header.

[Severity: Low]
This isn't a bug, but does this comment describe what the stack actually
does? Read literally, it says the HSR device takes a frame that already has
a foreign HSR header and adds its own header on top.

hsr_forward_do() in net/hsr/hsr_forward.c sends the supplied header as is:

	/* If this TX frame already has a HSR header then forward the
	 * frame with it and don't add one.
	 */
	if (frame->has_hsr_header && frame->skb_std) {
		skb = skb_clone(frame->skb_std, GFP_ATOMIC);
		...
		goto inject_into_stack;
	}

The fwd_hsr checks in raw_recv() expect the same thing. They only pass if
the sequence number and the bit-flipped source MAC written by pkt_send()
arrive unchanged:

	if (fwd_hsr) {
		if (hsr_hdr->sequence_nr != htons(hsr_seq - 1)) {
		...
		hsr_hdr->src[3] ^= 0x21;
		if (memcmp(hsr_hdr->src, slave_mac_addr, MAC_LEN)) {

Is the comment meant to cover two separate cases? That would be: accept a
foreign HSR header when has_hsr_header is 1, and prepend the stack's own
header when has_hsr_header is 0. If so, could it be reworded to say that
explicitly?

[ ... ]

> @@ -0,0 +1,496 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Simple test to verify the usage of the inline header used for HSR with
> + * ether type ETH_P_1588.
> + * The inline header has to be stripped, the sent packet must only appear on the
> + * specified port and the interface needs to accept a foreign HSR header and
> + * prepend its own header.
> + *
> + * Socket handling inspired by raw.c from linuxptp.
> + *
> + */
> +#include <poll.h>
> +#include <stdbool.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <time.h>
> +#include <unistd.h>
> +
> +#include <linux/types.h>
> +#include <linux/hsr_ptp.h>
> +#include <linux/if_ether.h>
> +#include <net/if.h>
> +#include <netinet/in.h>
> +#include <netpacket/packet.h>
> +#include <sys/ioctl.h>
> +
> +#define MSEC_TO_NSEC(_x)	(_x * 1000000)
> +#define USEC_PER_SEC		1000000
> +#define NSEC_PER_SEC		1000000000
> +
> +#ifndef __packed
> +#define __packed __attribute__((packed))
> +#endif
> +
> +#define MAC_LEN  6
> +typedef uint8_t eth_addr[MAC_LEN];
> +
> +struct eth_hdr {
> +	eth_addr dst;
> +	eth_addr src;
> +	uint16_t type;
> +} __packed;
> +
> +struct hsr_hdr {
> +	eth_addr dst;
> +	eth_addr src;
> +	uint16_t type;
> +	uint16_t pathid_and_LSDU_size;
> +	uint16_t sequence_nr;
> +	uint16_t encap_type;
> +} __packed;
> +
> +struct hsr_meta_header {
> +	struct hsr_inline_header hsr_opt;
> +	union {
> +		struct hsr_hdr hsr_hdr;
> +		struct eth_hdr eth_hdr;
> +	};
> +} __packed;
> +
> +static uint8_t ptp_packet[] = {
> +	0x00, 0x12, 0x00, 0x2c, 0x00, 0x00, 0x02, 0x00,  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
> +	0x00, 0x00, 0x00, 0x00, 0x88, 0x88, 0x88, 0x88,  0x88, 0x88, 0x88, 0x88, 0x00, 0x01, 0x00, 0x01,
> +	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
> +};
> +
> +static uint8_t p2p_dst_mac[MAC_LEN] = {
> +	0x01, 0x80, 0xc2, 0x00, 0x00, 0x0e
> +};
> +
> +static uint8_t slave_mac_addr[MAC_LEN];
> +static int32_t fd_slaveA = -1;
> +static int32_t fd_slaveB = -1;
> +static int32_t fd_hsr = -1;
> +static uint16_t hsr_seq = 37;
> +
> +static void tsnorm(struct timespec *ts)
> +{
> +	while (ts->tv_nsec >= NSEC_PER_SEC) {
> +		ts->tv_nsec -= NSEC_PER_SEC;
> +		ts->tv_sec++;
> +	}
> +}
> +
> +static int64_t calcdiff(struct timespec t1, struct timespec t2)
> +{
> +	int64_t diff = USEC_PER_SEC * (long long)((int) t1.tv_sec - (int) t2.tv_sec);
> +
> +	diff += ((int) t1.tv_nsec - (int) t2.tv_nsec) / 1000;
> +	return diff;
> +}
> +
> +static int tsgreater(struct timespec *a, struct timespec *b)
> +{
> +	return ((a->tv_sec > b->tv_sec) ||
> +		(a->tv_sec == b->tv_sec && a->tv_nsec > b->tv_nsec));
> +}
> +
> +static int sk_interface_index(int fd, const char *name)
> +{
> +	struct ifreq ifreq;
> +	int32_t err;
> +
> +	memset(&ifreq, 0, sizeof(ifreq));
> +	strncpy(ifreq.ifr_name, name, sizeof(ifreq.ifr_name) - 1);
> +	err = ioctl(fd, SIOCGIFINDEX, &ifreq);
> +	if (err < 0) {
> +		printf("ioctl SIOCGIFINDEX failed: %m\n");
> +		return err;
> +	}
> +	return ifreq.ifr_ifindex;
> +}
> +
> +static int open_socket(const char *name)
> +{
> +	struct sockaddr_ll addr;
> +	int32_t fd, index;
> +
> +	fd = socket(AF_PACKET, SOCK_RAW, 0);
> +	if (fd < 0) {
> +		printf("socket failed: %m\n");
> +		goto err;
> +	}
> +	index = sk_interface_index(fd, name);
> +	if (index < 0)
> +		goto err;
> +
> +	memset(&addr, 0, sizeof(addr));
> +	addr.sll_ifindex = index;
> +	addr.sll_family = AF_PACKET;
> +	addr.sll_protocol = htons(ETH_P_ALL);
> +	if (bind(fd, (struct sockaddr *) &addr, sizeof(addr))) {
> +		printf("bind failed: %m\n");
> +		goto err;
> +	}
> +	if (setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE, name, strlen(name))) {
> +		printf("setsockopt SO_BINDTODEVICE failed: %m\n");
> +		goto err;
> +	}
> +
> +	return fd;
> +err:
> +	if (fd >= 0)
> +		close(fd);
> +	return -1;
> +}
> +
> +static int sk_interface_macaddr(const char *name)
> +{
> +	struct ifreq ifreq;
> +	int32_t err, fd;
> +
> +	memset(&ifreq, 0, sizeof(ifreq));
> +	strncpy(ifreq.ifr_name, name, sizeof(ifreq.ifr_name) - 1);
> +
> +	fd = socket(PF_INET, SOCK_DGRAM, IPPROTO_UDP);
> +	if (fd < 0) {
> +		printf("socket failed: %m\n");
> +		return -1;
> +	}
> +
> +	err = ioctl(fd, SIOCGIFHWADDR, &ifreq);
> +	if (err < 0) {
> +		printf("ioctl SIOCGIFHWADDR failed: %m\n");
> +		close(fd);
> +		return -1;
> +	}
> +
> +	close(fd);
> +
> +	memcpy(slave_mac_addr, &ifreq.ifr_hwaddr.sa_data, MAC_LEN);
> +	return 0;
> +}
> +
> +static int raw_open(const char *hsr_dev, const char *slaveA_dev, const char *slaveB_dev)
> +{
> +
> +	if (sk_interface_macaddr(slaveA_dev))
> +		goto err;
> +
> +	fd_slaveA = open_socket(slaveA_dev);
> +	if (fd_slaveA < 0)
> +		goto err;
> +
> +	fd_slaveB = open_socket(slaveB_dev);
> +	if (fd_slaveB < 0)
> +		goto err;
> +
> +	fd_hsr = open_socket(hsr_dev);
> +	if (fd_hsr < 0)
> +		goto err;
> +
> +	return 0;
> +
> +err:
> +	if (fd_slaveA >= 0)
> +		close(fd_slaveA);
> +	if (fd_slaveB >= 0)
> +		close(fd_slaveB);
> +	if (fd_hsr >= 0)
> +		close(fd_hsr);
> +
> +	return -1;
> +}
> +
> +static int sk_receive(int fd, void *buf, int buflen)
> +{
> +	struct iovec iov = { buf, buflen };
> +	uint8_t control[256];
> +	int32_t cnt = 0;
> +	struct msghdr msg;
> +
> +	memset(control, 0, sizeof(control));
> +	memset(&msg, 0, sizeof(msg));
> +
> +	msg.msg_iov = &iov;
> +	msg.msg_iovlen = 1;
> +	msg.msg_control = control;
> +	msg.msg_controllen = sizeof(control);
> +
> +	cnt = recvmsg(fd, &msg, MSG_DONTWAIT);
> +	if (cnt < 0)
> +		return 0;
> +	return cnt;
> +}
> +
> +static int raw_recv(int fd, bool fwd_hsr, void *sample, int sample_len)
> +{
> +	struct timespec now, end;
> +	struct hsr_hdr *hsr_hdr;
> +	uint8_t buf[1500];
> +	int32_t cnt;
> +
> +	/* The packet is expected to arrive within 100ms. HSR will send hello
> +	 * packets so there an end time and poll() will wait until this point.
> +	 */
> +	clock_gettime(CLOCK_MONOTONIC, &now);
> +	end = now;
> +	end.tv_nsec += MSEC_TO_NSEC(100);
> +	tsnorm(&end);
> +again:
> +
> +	cnt = sk_receive(fd, buf, sizeof(buf));
> +	if (cnt == 0) {
> +		int64_t sleep_time;
> +		struct pollfd pfd;
> +		int ret;
> +
> +		clock_gettime(CLOCK_MONOTONIC, &now);
> +		if (tsgreater(&now, &end))
> +			return 0;
> +
> +		sleep_time = calcdiff(end, now) / 1000;
> +		if (sleep_time <= 0)
> +			return 0;
> +
> +		pfd.fd = fd;
> +		pfd.events = POLLIN;
> +		ret = poll(&pfd, 1, sleep_time);
> +		if (ret <= 0)
> +			return ret;
> +		goto again;
> +	}
> +
> +	if (cnt < sizeof(struct hsr_hdr))
> +		goto again;
> +
> +	hsr_hdr = (void *)buf;
> +	/* Embedded magic packet passed? */
> +	if (hsr_hdr->type == htons(ETH_P_1588)) {
> +		struct hsr_inline_header *hsr_opt = (void *)buf;
> +
> +		if (hsr_opt->magic == htonl(HSR_INLINE_HDR)) {
> +			printf("Error: Found HSR_INLINE_HDR\n");
> +			return -1;
> +		}
> +	}
> +	/* Assuming it is *our* network and nobody but the test here sends
> +	 * packets to p2p_dst_mac. Therefore any received packet needs to be
> +	 * ours and every mismatch is considered as error.
> +	 */
> +	if (memcmp(hsr_hdr->dst, p2p_dst_mac, MAC_LEN))
> +		goto again;
> +
> +	if (hsr_hdr->type != htons(ETH_P_HSR)) {
> +		printf("Error: Unexpected ether type: 0x%x\n", ntohs(hsr_hdr->type));
> +		return -1;
> +	}
> +
> +	if (hsr_hdr->encap_type != htons(ETH_P_1588)) {
> +		printf("Error: Unexpected encapsulated type: 0x%x\n",
> +		       htons(hsr_hdr->encap_type));
> +		return -1;
> +	}
> +
> +	if (fwd_hsr) {
> +		if (hsr_hdr->sequence_nr != htons(hsr_seq - 1)) {
> +			printf("Error: Packet has wrong seq nr, %d vs %d.\n",
> +			       ntohs(hsr_hdr->sequence_nr), hsr_seq - 1);
> +			return -1;
> +		}
> +		/* Undo the SRC MAC change in pkt_send() */
> +		hsr_hdr->src[3] ^= 0x21;
> +		if (memcmp(hsr_hdr->src, slave_mac_addr, MAC_LEN)) {
> +			printf("Error: Packet has wrong SRC-MAC\n");
> +			return -1;
> +		}
> +	}
> +
> +	if (cnt < sizeof(struct hsr_hdr) + sample_len) {
> +		printf("Error: Packet %d is too small for data check\n", cnt);
> +		return -1;
> +	}
> +
> +	if (!memcmp(&buf[sizeof(struct hsr_hdr)], sample, sample_len))
> +		return 1;
> +
> +	printf("Error: Packet did not match the sample\n");
> +	return -1;
> +}
> +
> +static int recv_verify(int port, bool fwd_hsr, void *sample, int sample_len)
> +{
> +	int32_t error = 0;
> +	int32_t ret;
> +
> +	ret = raw_recv(fd_slaveA, fwd_hsr, sample, sample_len);
> +	if (ret < 0)
> +		return ret;
> +	if (port == HSR_INLINE_HDR_PORT_A && ret == 0) {
> +		printf("Error: Missing packet on portA\n");
> +		error = 1;
> +	}
> +	if (port == HSR_INLINE_HDR_PORT_B && ret == 1) {
> +		printf("Error: Not expecting packet on portA\n");
> +		error = 1;
> +	}
> +
> +	ret = raw_recv(fd_slaveB, fwd_hsr, sample, sample_len);
> +	if (ret < 0)
> +		return ret;
> +	if (port == HSR_INLINE_HDR_PORT_B && ret == 0) {
> +		printf("Error: Missing packet on portB\n");
> +		error = 1;
> +	}
> +	if (port == HSR_INLINE_HDR_PORT_A && ret == 1) {
> +		printf("Error: Not expecting packet on portB\n");
> +		error = 1;
> +	}
> +	return error;
> +}
> +
> +static int32_t pkt_send(int port, bool hsr_hdr, void *data, int data_len)
> +{
> +	struct hsr_meta_header *hdr;
> +	uint8_t packet[200];
> +	ssize_t cnt;
> +	size_t len;
> +
> +	memset(packet, 0, sizeof(packet));
> +
> +	len = sizeof(struct hsr_inline_header);
> +	hdr = (struct hsr_meta_header *)packet;
> +	memset(&hdr->hsr_opt, 0, sizeof(hdr->hsr_opt));
> +	hdr->hsr_opt.magic = htonl(HSR_INLINE_HDR);
> +	hdr->hsr_opt.eth_type = htons(ETH_P_1588);
> +	if (port != HSR_INLINE_HDR_PORT_A && port != HSR_INLINE_HDR_PORT_B) {
> +		printf("Wrong port requested\n");
> +		return -1;
> +	}
> +	hdr->hsr_opt.req_tx_port = port;
> +
> +	if (hsr_hdr) {
> +		uint16_t pathid_size;
> +
> +		len += sizeof(struct hsr_hdr);
> +		memcpy(&packet[len], data, data_len);
> +
> +		hdr->hsr_opt.has_hsr_header = 1;
> +
> +		memcpy(&hdr->hsr_hdr.dst, p2p_dst_mac, MAC_LEN);
> +		memcpy(&hdr->hsr_hdr.src, slave_mac_addr, MAC_LEN);
> +		/* Flip a bit in SRC MAC addr so it does not look like hosts */
> +		hdr->hsr_hdr.src[3] ^= 0x21;
> +
> +		hdr->hsr_hdr.type = htons(ETH_P_HSR);
> +		hdr->hsr_hdr.sequence_nr = htons(hsr_seq++);
> +		hdr->hsr_hdr.encap_type = htons(ETH_P_1588);
> +
> +		/* The resulting packet must be alteast 66 bytes */
> +		if (data_len + sizeof(struct hsr_hdr) < 66)
> +			data_len = 66 - sizeof(struct hsr_hdr);
> +
> +		pathid_size = data_len + sizeof(struct hsr_hdr) - sizeof(struct eth_hdr);
> +		pathid_size |= (port - 1) << 12;
> +
> +		hdr->hsr_hdr.pathid_and_LSDU_size = htons(pathid_size);
> +	} else {
> +		len += sizeof(struct eth_hdr);
> +		hdr->hsr_opt.has_hsr_header = 0;
> +
> +		memcpy(&hdr->eth_hdr.dst, p2p_dst_mac, MAC_LEN);
> +		memcpy(&hdr->eth_hdr.src, slave_mac_addr, MAC_LEN);
> +		hdr->eth_hdr.type = htons(ETH_P_1588);
> +
> +		memcpy(&packet[len], data, data_len);
> +	}
> +
> +	cnt = send(fd_hsr, packet, len + data_len, 0);
> +	if (cnt < 1)
> +		return -1;
> +
> +	return cnt;
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	char *slaveA = NULL, *slaveB = NULL, *hsr_dev = NULL;
> +	char *msg_mode;
> +	int opt;
> +
> +	while ((opt = getopt(argc, argv, "A:B:H:")) != -1) {
> +		switch (opt) {
> +		case 'A':
> +			slaveA = strdup(optarg);
> +			break;
> +
> +		case 'B':
> +			slaveB = strdup(optarg);
> +			break;
> +
> +		case 'H':
> +			hsr_dev = strdup(optarg);
> +			break;
> +		default: /* '?' */
> +			fprintf(stderr, "Usage: %s -A slaveA -B slaveB -H hsr_device\n",
> +				argv[0]);
> +			exit(EXIT_FAILURE);
> +		}
> +	}
> +
> +	if (!slaveA || !slaveB || !hsr_dev) {
> +		fprintf(stderr, "Missing network devices\n");
> +		exit(EXIT_FAILURE);
> +	}
> +
> +	if (raw_open(hsr_dev, slaveA, slaveB) < 0)
> +		return EXIT_FAILURE;
> +
> +	msg_mode = "PortA, no-hsr-header";
> +	if (pkt_send(HSR_INLINE_HDR_PORT_A, false, ptp_packet, sizeof(ptp_packet)) < 0) {
> +		printf("Sending failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +	if (recv_verify(HSR_INLINE_HDR_PORT_A, false, ptp_packet, sizeof(ptp_packet))) {
> +		printf("Verify failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +
> +	ptp_packet[16 + 4]++;
> +	msg_mode = "PortB, no-hsr-header";
> +	if (pkt_send(HSR_INLINE_HDR_PORT_B, false, ptp_packet, sizeof(ptp_packet)) < 0) {
> +		printf("Sending failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +	if (recv_verify(HSR_INLINE_HDR_PORT_B, false, ptp_packet, sizeof(ptp_packet))) {
> +		printf("Verify failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +
> +	ptp_packet[16 + 4]++;
> +	msg_mode = "PortA, hsr-header";
> +	if (pkt_send(HSR_INLINE_HDR_PORT_A, true, ptp_packet, sizeof(ptp_packet)) < 0) {
> +		printf("Sending failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +	if (recv_verify(HSR_INLINE_HDR_PORT_A, true, ptp_packet, sizeof(ptp_packet))) {
> +		printf("Verify failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +
> +	ptp_packet[16 + 4]++;
> +	msg_mode = "PortB, hsr-header";
> +	if (pkt_send(HSR_INLINE_HDR_PORT_B, true, ptp_packet, sizeof(ptp_packet)) < 0) {
> +		printf("Sending failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +	if (recv_verify(HSR_INLINE_HDR_PORT_B, true, ptp_packet, sizeof(ptp_packet))) {
> +		printf("Verify failed: %s\n", msg_mode);
> +		return EXIT_FAILURE;
> +	}
> +
> +	return EXIT_SUCCESS;
> +}
>

[Severity: Low]
This isn't a bug, but should this be ntohs() rather than htons()?

hsr_hdr->encap_type is read off the wire in network byte order. The
check just above compares it against htons(ETH_P_1588), so for the
printf() it needs converting to host order. The ether type error a few
lines earlier already does that with ntohs(hsr_hdr->type).

htons() and ntohs() do the same swap on both little and big endian
hosts, so the printed value is correct either way. Using ntohs() here
would match the neighbouring diagnostic and make the direction of the
conversion obvious to the next reader of raw_recv().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-hsr_ptp-v14-0-1511ffd4c362%40linutronix.de
